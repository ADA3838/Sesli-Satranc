import SatrancCekirdek
import SwiftUI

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
  /// Kişinin en son seçtiği seviye.
  @AppStorage("level") var level = 1
  @Published private(set) var isAnalysis = false
  /// "Sen 9:32, rakip 10:00"; süresiz oyunda boş.
  @Published private(set) var clock = ""

  private let voice = Voice()
  private let engine = StockfishEngine()
  private lazy var game = Game(engine: engine, level: level)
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
    // Uygulama konuşurken ya da düşünürken oyuncunun süresi işlemez.
    if state == .idle || state == .listening { await game.startClock() }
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
      conversation?.cancel()
      voice.stopListening()
      conversation = Task { await deliver(reply) }
    case nil: break
    }
  }

  private static func short(_ seconds: TimeInterval) -> String {
    let total = Int(seconds)
    return "\(total / 60):" + (total % 60 < 10 ? "0" : "") + "\(total % 60)"
  }

  private func prepare() async {
    voice.expected = Turkish.expectedPhrases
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
      conversation?.cancel()
      voice.stopSpeaking()
      conversation = Task { await converse() }
    }
  }

  /// Düğmeler ve yazı kutusu için.
  func send(_ text: String) {
    guard state == .idle || state == .speaking else { return }
    conversation?.cancel()
    voice.stopSpeaking()
    state = .thinking
    conversation = Task {
      heard = text
      await deliver(await game.handle([text]))
    }
  }

  private func converse() async {
    state = .listening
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
    level = reply.level
    isAsking = reply.isQuestion
    if reply.isUnclear {
      voice.signalUnclear()
      state = .idle
      return
    }
    await tell(reply.text)
  }

  private func tell(_ text: String) async {
    answer = text
    state = .speaking
    await voice.say(text)
    // Araya girip konuşan kişi yeni bir dinleme başlatmış olabilir.
    if !Task.isCancelled { state = .idle }
  }

  private func announce(_ text: String) async {
    answer = text
    await voice.say(text)
  }
}
