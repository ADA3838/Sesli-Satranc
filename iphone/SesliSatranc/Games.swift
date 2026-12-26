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

/// Saklanan oyunun bütün hamlelerini baştan sona ya da her dokunuşta sıradaki hamleyi dinletir.
struct ReplayView: View {
  @ObservedObject var model: AppModel
  let game: FinishedGame
  let number: Int
  @State private var replay: Replay
  @State private var playing: Task<Void, Never>?
  @State private var isAskingToDelete = false
  @State private var hasFailed = false
  @Environment(\.dismiss) private var dismiss

  init(model: AppModel, game: FinishedGame, number: Int) {
    self.model = model
    self.game = game
    self.number = number
    _replay = State(initialValue: Replay(game))
  }

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        Text(replay.text).font(.title2)
        Button(playing == nil ? "Tüm hamleleri dinle" : "Durdur", action: togglePlay)
        Button("Sıradaki hamle") { step(replay.number + 1) }
        Button("Önceki hamle") { step(replay.number - 1) }
        Button("Başa dön") { step(0) }
        BoardView(position: replay.position, lastMove: replay.lastMove)
        Button("Oyunu sil", role: .destructive) {
          stop()
          isAskingToDelete = true
        }
      }
      .buttonStyle(.bordered)
      .controlSize(.large)
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding()
    }
    .navigationTitle("Oyun \(number)")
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

  private func stop() {
    playing?.cancel()
    playing = nil
    model.stopReading()
  }

  private func step(_ to: Int) {
    stop()
    replay.go(to: to)
    model.sample(replay.text)
  }

  private func togglePlay() {
    if playing != nil { return stop() }
    model.stopReading()
    replay.go(to: 0)
    playing = Task {
      repeat {
        replay.go(to: replay.number + 1)
        await model.speak(replay.text)
        if Task.isCancelled { return }
        try? await Task.sleep(nanoseconds: 700_000_000)
        if Task.isCancelled { return }
      } while !replay.isAtEnd
      playing = nil
    }
  }
}
