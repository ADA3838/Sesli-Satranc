import SatrancCekirdek
import SwiftUI
import UIKit

/// Yeni oyun ekranındaki seçimler; en son nasıl seçildiyse öyle saklanır.
struct Choices: Codable, Equatable {
  var side = SideChoice.white
  var level = 1
  /// 0: süresiz
  var minutes = 0
  var increment = 0
  var preferences = Preferences()
  /// Oyun bitince Oyunlarım'a eklensin mi?
  var savesGame = true

  private static let key = "secimler"

  init() {}

  /// Önceki sürümün sakladığı seçimlerde savesGame yoktur.
  init(from decoder: Decoder) throws {
    let c = try decoder.container(keyedBy: CodingKeys.self)
    side = try c.decode(SideChoice.self, forKey: .side)
    level = try c.decode(Int.self, forKey: .level)
    minutes = try c.decode(Int.self, forKey: .minutes)
    increment = try c.decode(Int.self, forKey: .increment)
    preferences = try c.decode(Preferences.self, forKey: .preferences)
    savesGame = try c.decodeIfPresent(Bool.self, forKey: .savesGame) ?? true
  }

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
  /// Yanıtın altında, sorunu çözen ekranı açan düğme.
  enum Help { case subscription, microphone }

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
  @Published private(set) var help: Help?
  /// "Sen 9:32, rakip 10:00"; süresiz oyunda boş.
  @Published private(set) var clock = ""

  private let settings = AppSettings.shared
  private let store = Store.shared
  private let voice = Voice()
  private let engine = StockfishEngine()
  private lazy var game = Game(engine: engine, level: choices.level)
  private var conversation: Task<Void, Never>?
  private var started = false
  private var isPrepared = false
  private var isWelcomed = false
  /// Süren oyunun Oyunlarım'daki kimliği; geri alınıp yeniden bitirilirse aynı kayıt yenilenir.
  private var savedAs: String?
  /// Tanıtım, Ayarlar ve Oyunlarım ekranlarının okuduğu.
  private var reading: Task<Void, Never>?

  /// Uygulama açılınca: ses ve mağaza hazırlanır, tanıtım da bu sesle okunur.
  func prepareVoice() {
    guard !isPrepared else { return }
    isPrepared = true
    try? voice.prepare()
    store.onChange = { [weak self] in self?.storeChanged() }
    store.start()
  }

  /// Tanıtım bitince ya da daha önce görüldüyse hemen.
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
      try await engine.start()
      // Abonelik telefondaki kayıttan okunur; gecikirse kişi en çok iki saniye bekler.
      for _ in 0..<20 where store.state == .unknown {
        try await Task.sleep(nanoseconds: 100_000_000)
      }
      await game.setCanStart(store.state != .none)
      isWelcomed = true
      await deliver(await game.welcome(settings.savedGame))
    } catch StockfishEngine.Failure.networksMissing {
      await tell("Stockfish'in veri dosyaları uygulamada yok. Projeyi yeniden derlemek gerekiyor.")
    } catch {
      await tell("Uygulama hazırlanamadı. Kapatıp yeniden aç.")
    }
  }

  /// Abonelik durumu öğrenildi ya da değişti.
  private func storeChanged() {
    guard isWelcomed else { return }
    Task { await game.setCanStart(store.state != .none) }
  }

  /// Oyun ekranına dönüldü. Bu arada abone olan kişi hemen oynamaya başlayabilsin.
  func returned() {
    guard isWelcomed, help == .subscription, store.state == .active,
      state == .idle || state == .speaking
    else { return }
    interrupt()
    state = .thinking
    conversation = Task {
      await game.setCanStart(true)
      await deliver(await game.welcome())
    }
  }

  // MARK: Oyun dışındaki ekranlar

  /// VoiceOver kapalıyken ekranı uygulama okur; açıkken iki ses birden konuşmaz.
  func read(_ text: String) {
    if !UIAccessibility.isVoiceOverRunning { sample(text) }
  }

  func sample(_ text: String) {
    reading?.cancel()
    reading = Task { await voice.say(text) }
  }

  /// Söz bitene ya da kesilene kadar bekler.
  func speak(_ text: String) async {
    let new = Task { await voice.say(text) }
    reading = new
    await new.value
  }

  /// Oyunlarım'da kişi bir şey söyleyene kadar bekler. nil: bekleme kesildi.
  func waitForReplayCommand() async throws -> ReplayCommand? {
    voice.expected = ReplayCommand.expected
    let texts = try await voice.wait { ReplayCommand.of($0, isSettled: $1) != nil }
    return ReplayCommand.of(texts, isSettled: true)
  }

  func stopWaiting() { voice.discardListening() }

  func analyst(for game: FinishedGame) -> Analyst { Analyst(engine: engine, game: game) }

  func stopReading() {
    guard reading != nil else { return }
    reading?.cancel()
    reading = nil
    voice.stopSpeaking()
  }

  /// Başka bir ekran açılıyor: süren konuşma kesilir, dinleme kapanır.
  func quiet() {
    switch state {
    case .speaking:
      interrupt()
      state = .idle
    case .listening: voice.discardListening()
    case .idle, .thinking: break
    }
  }

  func setPreferences(_ new: Preferences) {
    choices.preferences = new
    Task { await game.setPreferences(new) }
  }

  /// Yarım oyunu saklar; uygulama kapatılsa da bir sonraki açılışta sürer.
  private func keep() async {
    if isWelcomed { settings.savedGame = await game.saved() }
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
    voice.discardListening()
    // Rakip düşünürken hamle yarımdır; o zaman yanıt gelince saklanır.
    if state != .thinking { Task { await keep() } }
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

  #if DEBUG
    /// Mağaza görüntüleri için: sözleri sırayla, bir öncekinin yanıtı bitince gönderir.
    func play(_ texts: [String]) async {
      for text in texts {
        while !isWelcomed || state != .idle {
          try? await Task.sleep(nanoseconds: 200_000_000)
          if Task.isCancelled { return }
        }
        send(text)
      }
    }
  #endif

  private func converse() async {
    state = .listening
    voice.expected = Turkish.expectedPhrases(in: position)
    let texts: [String]
    do {
      texts = try await voice.listen { [position, isAsking] in
        Turkish.pauseBeforeClosing(after: $0, in: position, isAnswer: isAsking)
      }
    } catch Voice.Failure.notAllowed {
      help = .microphone
      return await tell(
        "Mikrofon ya da konuşma tanıma izni kapalı. Aşağıdaki düğmeyle izin sayfasını açabilir ya da hamleni yazabilirsin."
      )
    } catch Voice.Failure.notSupported {
      return await tell("Bu iPhone Türkçe konuşmayı tanıyamıyor. Hamleni yazarak oynayabilirsin.")
    } catch Voice.Failure.unavailable {
      return await tell(
        "Konuşma tanıma şu an çalışmıyor. İnternet bağlantını denetle ya da hamleni yaz.")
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
    help = reply.needsSubscription ? .subscription : nil
    if reply.started != nil { savedAs = nil }
    let kept = reply.finished.flatMap(save)
    await keep()
    if Task.isCancelled { return }
    if reply.isUnclear {
      voice.signalUnclear()
      state = .idle
      return
    }
    // Ücret ve deneme süresi, düğmeye dokunmadan önce burada da söylenir.
    let cost = store.offer?.sentence ?? "Ücretini abonelik ekranında görebilirsin."
    let text = [reply.text, reply.needsSubscription ? cost : nil, kept].compactMap { $0 }
    await tell(text.joined(separator: " "), then: reply.spokenDetails)
  }

  /// Kişi istediyse biten oyunu saklar; söylenecek sözü döndürür.
  private func save(_ finished: FinishedGame) -> String? {
    guard choices.savesGame else { return nil }
    var game = finished
    game.id = savedAs ?? UUID().uuidString
    guard let number = SavedGames.shared.save(game) else {
      return "Oyun kaydedilemedi, telefonda yer kalmamış olabilir."
    }
    savedAs = game.id
    return "Oyunlarım'a Oyun \(number) olarak kaydedildi."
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
