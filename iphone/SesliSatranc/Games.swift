import SatrancCekirdek
import SwiftUI

/// Oyunlarım'ın telefondaki dosyası.
@MainActor
final class SavedGames: ObservableObject {
  static let shared = SavedGames()

  @Published private(set) var archive: GameArchive

  private init() {
    let folder = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
    archive = GameArchive(file: folder.appendingPathComponent("oyunlar.txt"))
  }

  /// Oyunun numarası; saklanamadıysa nil.
  func save(_ game: FinishedGame) -> Int? { try? archive.save(game) }

  /// false: silinemedi.
  func delete(_ id: String) -> Bool { (try? archive.delete(id: id)) != nil }
}

/// Saklanan oyunlar; yalnız sıra numaralarıyla.
struct GamesView: View {
  @ObservedObject var model: AppModel
  @ObservedObject private var saved = SavedGames.shared
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    NavigationStack {
      List {
        if saved.archive.games.isEmpty {
          Text(
            "Henüz kaydedilmiş oyunun yok. Yeni oyun ekranında Biten oyunu kaydet seçiliyse oyun bitince buraya eklenir."
          )
        }
        ForEach(Array(saved.archive.games.enumerated()), id: \.element.id) { at, game in
          NavigationLink("Oyun \(at + 1)") {
            ReplayView(model: model, game: game, number: at + 1)
          }
        }
      }
      .navigationTitle("Oyunlarım")
      .closable(dismiss)
    }
  }
}

/// Saklanan oyunu dinletir: baştan sona ya da düğmeyle ve sesle hamle hamle. Kişi hamleleri kendi tahtasında
/// yaparken süre sınırı olmadan bekler. Analizde her hamlenin puanı ve oyuncunun yanlışları da söylenir.
struct ReplayView: View {
  private enum Mode { case still, playing, listening }

  @ObservedObject var model: AppModel
  let game: FinishedGame
  let number: Int
  /// nil: analiz değil, yalnız hamleler.
  @State private var analyst: Analyst?
  @State private var replay: Replay
  @State private var text: String
  @State private var mode = Mode.still
  @State private var running: Task<Void, Never>?
  @State private var isAskingToDelete = false
  @State private var hasFailed = false
  @Environment(\.dismiss) private var dismiss

  init(model: AppModel, game: FinishedGame, number: Int, isAnalysis: Bool = false) {
    self.model = model
    self.game = game
    self.number = number
    let replay = Replay(game)
    _replay = State(initialValue: replay)
    _text = State(initialValue: replay.text)
    _analyst = State(initialValue: isAnalysis ? model.analyst(for: game) : nil)
  }

  private var isAnalysis: Bool { analyst != nil }

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        Text(text).font(.title2)
        if mode != .listening {
          Text(isAnalysis ? "\(Texts.replayHint) \(Texts.analysisHint)" : Texts.replayHint)
        }
        Button("Sesle ilerle", action: listen)
        if mode != .still { Button("Durdur", action: stop) }
        // Dinlerken gizlenir: VoiceOver "Sıradaki hamle" diye okursa uygulama bunu kişinin sözü sanırdı.
        if mode != .listening { steps }
        BoardView(position: replay.position, lastMove: replay.lastMove)
        if mode != .listening, !isAnalysis {
          Button("Oyunu sil", role: .destructive) {
            stop()
            isAskingToDelete = true
          }
        }
      }
      .buttonStyle(.bordered)
      .controlSize(.large)
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding()
    }
    .navigationTitle(isAnalysis ? "Oyun \(number) analizi" : "Oyun \(number)")
    .onDisappear(perform: stop)
    .alert("Oyun \(number) silinsin mi?", isPresented: $isAskingToDelete) {
      Button("Sil", role: .destructive) {
        if SavedGames.shared.delete(game.id) { dismiss() } else { hasFailed = true }
      }
      Button("Vazgeç", role: .cancel) {}
    } message: {
      Text("Bu oyun geri getirilemez. Sonraki oyunların numarası bir azalır.")
    }
    .alert("Oyun silinemedi", isPresented: $hasFailed) { Button("Tamam") {} }
  }

  @ViewBuilder private var steps: some View {
    Button("Tüm hamleleri dinle", action: play)
    Button("Sıradaki hamle") { step(replay.number + 1) }
    Button("Önceki hamle") { step(replay.number - 1) }
    Button("Başa dön") { step(0) }
    if !isAnalysis {
      NavigationLink("Analiz et") {
        ReplayView(model: model, game: game, number: number, isAnalysis: true)
      }
    }
  }

  /// Süren konuşma, dinleme ve bekleyen puan bırakılır.
  private func stop() {
    running?.cancel()
    running = nil
    mode = .still
    model.stopReading()
    model.stopWaiting()
  }

  /// Konumu gösterir, söyler ve söz bitene kadar bekler; analizde önce puanlar gelir.
  private func go(to new: Int) async {
    if Task.isCancelled { return }
    replay.go(to: new)
    let plain = replay.text
    guard let analyst else { return await tell(plain) }
    let comment = try? await analyst.text(at: replay.number)
    if Task.isCancelled { return }
    if !replay.isAtEnd {
      // Kişi hamleyi tahtasında yaparken sıradakinin puanı hazırlanır.
      let next = replay.number + 1
      Task { _ = try? await analyst.text(at: next) }
    }
    await tell(comment ?? "\(plain) \(Analyst.failure)")
  }

  private func tell(_ words: String) async {
    text = words
    await model.speak(words)
  }

  private func step(_ to: Int) {
    stop()
    running = Task { await go(to: to) }
  }

  private func play() {
    stop()
    replay.go(to: 0)
    mode = .playing
    running = Task {
      repeat {
        await go(to: replay.number + 1)
        if Task.isCancelled { return }
        try? await Task.sleep(nanoseconds: 700_000_000)
        if Task.isCancelled { return }
      } while !replay.isAtEnd
      mode = .still
    }
  }

  /// Söz bekler, hamleyi söyler, yeniden bekler. Mikrofon uygulama konuşurken kapalıdır, kendi sesini duymaz.
  private func listen() {
    guard mode != .listening else { return }
    stop()
    if replay.isAtEnd {
      replay.go(to: 0)
      text = replay.text
    }
    mode = .listening
    running = Task {
      var problem: String?
      do {
        while !replay.isAtEnd, let command = try await model.waitForReplayCommand() {
          if Task.isCancelled { return }
          switch command {
          case .next: await go(to: replay.number + 1)
          case .previous: await go(to: replay.number - 1)
          case .again: await go(to: replay.number)
          }
          if Task.isCancelled { return }
        }
      } catch Voice.Failure.notAllowed {
        problem =
          "Mikrofon ya da konuşma tanıma izni kapalı. Ayarlar ekranından açabilir ya da düğmelerle ilerleyebilirsin."
      } catch {
        problem = "Şu an dinleyemiyorum. Düğmelerle ilerleyebilir ya da biraz sonra yeniden deneyebilirsin."
      }
      if Task.isCancelled { return }
      mode = .still
      if let problem { await tell(problem) }
    }
  }
}
