import SatrancCekirdek
import SwiftUI

/// Yeni oyun ekranındaki seçimler; en son nasıl seçildiyse öyle saklanır.
struct Choices: Codable, Equatable {
  var side = SideChoice.white
  var level = 1
  /// 0: süresiz
  var minutes = 0
  var increment = 0
  var preferences = Preferences()

  private static let key = "secimler"

  static func load() -> Choices {
    if let data = UserDefaults.standard.data(forKey: key),
      let saved = try? JSONDecoder().decode(Choices.self, from: data)
    {
      return saved
    }
    // Önceki sürüm yalnız seviyeyi saklıyordu.
    var new = Choices()
    new.level = min(max(UserDefaults.standard.integer(forKey: "level"), 1), 8)
    return new
  }

  func save() {
    if let data = try? JSONEncoder().encode(self) { UserDefaults.standard.set(data, forKey: Self.key) }
  }
}

@MainActor
final class AppModel: ObservableObject {
  enum State { case idle, listening, thinking, speaking }

  @Published private(set) var state = State.idle
  @Published private(set) var heard = ""
  @Published private(set) var answer = "Stockfish hazırlanıyor."
  @Published private(set) var position = Position.start
  @Published private(set) var lastMove: Move?
  /// Uygulama soru sordu; "dört" gibi tek başına bir sayı yanıt sayılır.
  private var isAsking = false
  /// Son hamleden sonra yazıda duran bilgiler: puan, en iyi hamleler, açılış.
  @Published private(set) var details: [String] = []
  /// Sesle seçilenler de buraya yazılır.
  private(set) var choices = Choices.load() {
    didSet { if choices != oldValue { choices.save() } }
  }
  /// Rakibin hamlesi söylendi, ek bilgiler okunuyor: oyuncunun süresi işler.
  private var isReadingDetails = false
  @Published private(set) var isAnalysis = false
  /// "Sen 9:32, rakip 10:00"; süresiz oyunda boş.
  @Published private(set) var clock = ""

  private let voice = Voice()
  private let engine = StockfishEngine()
  private lazy var game = Game(engine: engine, level: choices.level)
  private var conversation: Task<Void, Never>?
  private var started = false

  func start() {
    guard !started else { return }
    started = true
    state = .thinking
    conversation = Task { await prepare() }
    Task { [weak self] in
      while let self {
        await self.tick()
        try? await Task.sleep(nanoseconds: 500_000_000)
      }
    }
  }

  /// Süreyi gösterir, azalınca ve bitince haber verir.
  private func tick() async {
    // Stockfish düşünürken ve hamlesi söylenirken oyuncunun süresi işlemez.
    if state == .idle || state == .listening || isReadingDetails { await game.startClock() }
    let event = await game.tick()
    let times = await game.clockTimes()
    let text = times.map { "Sen \(Self.short($0.player)), rakip \(Self.short($0.engine))" } ?? ""
    if text != clock { clock = text }
    switch event {
    case .warning(let text):
      // Dinlerken konuşulursa mikrofon uygulamanın sesini duyar; titreşimle yetinilir.
      if state == .idle {
        conversation = Task { await tell(text) }
      } else {
        voice.buzz()
      }
    case .flag(let reply):
      interrupt()
      voice.discardListening()
      conversation = Task { await deliver(reply) }
    case nil: break
    }
  }

  private static func short(_ seconds: TimeInterval) -> String {
    let total = Int(seconds)
    return "\(total / 60):" + (total % 60 < 10 ? "0" : "") + "\(total % 60)"
  }

  private func prepare() async {
    await game.setPreferences(choices.preferences)
    await game.setAnnouncer { [weak self] text in await self?.announce(text) }
    do {
      try await voice.prepare()
      try await engine.start()
      await deliver(await game.welcome())
    } catch StockfishEngine.Failure.networksMissing {
      await tell("Stockfish'in veri dosyaları uygulamada yok. Projeyi yeniden derlemek gerekiyor.")
    } catch {
      await tell("Uygulama hazırlanamadı. Kapatıp yeniden aç.")
    }
  }

  /// Büyük düğme ve iki parmakla çift dokunma. Mikrofon yalnız böyle açılır, kendisi kapanır.
  func talk() {
    switch state {
    case .thinking: return
    case .listening: voice.stopListening()
    case .idle, .speaking:
      interrupt()
      conversation = Task { await converse() }
    }
  }

  private func interrupt() {
    conversation?.cancel()
    isReadingDetails = false
    voice.stopSpeaking()
  }

  /// Uygulama arkaya geçti: mikrofon kapanır.
  func leave() {
    if state == .listening { voice.discardListening() }
  }

  func comeBack() { voice.resume() }

  /// Yeni oyun ekranından. Seçilenler sesle söylenmiş gibi oyuna gönderilir.
  func newGame(_ new: Choices) {
    choices = new
    let side = [SideChoice.white: "beyaz", .black: "siyah", .random: "rastgele"][new.side]!
    let clock = new.minutes == 0 ? "süresiz" : "\(new.minutes) dakika artı \(new.increment) saniye"
    send("yeni oyun, seviye \(new.level), \(side), \(clock)")
  }

  /// Düğmeler ve yazı kutusu için.
  func send(_ text: String) {
    guard state == .idle || state == .speaking else { return }
    interrupt()
    state = .thinking
    conversation = Task {
      await game.setPreferences(choices.preferences)
      heard = text
      await deliver(await game.handle([text]))
    }
  }

  private func converse() async {
    state = .listening
    voice.expected = Turkish.expectedPhrases(in: position)
    let texts: [String]
    do {
      texts = try await voice.listen { [position, isAsking] in
        Turkish.pauseBeforeClosing(after: $0, in: position, isAnswer: isAsking)
      }
    } catch Voice.Failure.notAllowed {
      return await tell("Mikrofon ve konuşma tanıma izni gerekiyor. Ayarlar'dan izin verebilirsin.")
    } catch {
      return await tell("Şu an dinleyemiyorum. Biraz sonra yeniden dene.")
    }
    if Task.isCancelled { return }
    // Bir şey söylenmediyse uygulama da bir şey söylemez.
    guard let first = texts.first else { return state = .idle }
    heard = first
    state = .thinking
    await deliver(await game.handle(texts, heardAt: voice.heardAt))
  }

  private func deliver(_ reply: Reply) async {
    position = reply.position
    lastMove = reply.lastMove
    isAnalysis = reply.isAnalysis
    details = reply.shownDetails
    choices.level = reply.level
    if let started = reply.started {
      choices.side = started.side
      choices.minutes = started.clock?.minutes ?? 0
      choices.increment = started.clock?.increment ?? 0
    }
    isAsking = reply.isQuestion
    if reply.isUnclear {
      voice.signalUnclear()
      state = .idle
      return
    }
    await tell(reply.text, then: reply.spokenDetails)
  }

  private func tell(_ text: String, then details: [String] = []) async {
    answer = text
    state = .speaking
    await voice.say(text)
    if !details.isEmpty, !Task.isCancelled {
      isReadingDetails = true
      await voice.say(details.joined(separator: " "))
      if !Task.isCancelled { isReadingDetails = false }
    }
    // Araya girip konuşan kişi yeni bir dinleme başlatmış olabilir.
    if !Task.isCancelled { state = .idle }
  }

  private func announce(_ text: String) async {
    answer = text
    await voice.say(text)
  }
}
