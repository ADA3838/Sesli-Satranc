import SatrancCekirdek
import SwiftUI

@main
struct SesliSatrancApp: App {
  var body: some Scene {
    WindowGroup { ContentView() }
  }
}

struct ContentView: View {
  enum Page: String, Identifiable {
    case games, help, settings, menu, subscription
    var id: String { rawValue }
  }

  @StateObject private var model = AppModel()
  @State private var typed = ""
  @State private var isChoosing = false
  @State private var page: Page?
  @ObservedObject private var settings = AppSettings.shared
  @ObservedObject private var store = Store.shared
  @Environment(\.scenePhase) private var phase

  var body: some View {
    ScrollView {
      VStack(spacing: 20) {
        Button { model.talk() } label: {
          Label(buttonTitle, systemImage: model.state == .listening ? "waveform" : "mic.fill")
            .font(.largeTitle.bold())
            .frame(maxWidth: .infinity, minHeight: 220)
        }
        .buttonStyle(.borderedProminent)
        .disabled(model.state == .thinking)
        .accessibilityLabel(buttonTitle)
        .accessibilityHint("Çift dokun ve hamleni söyle, mikrofon kendisi kapanır")
        // VoiceOver düğmenin adını okuyup mikrofona karışmasın.
        .accessibilityAddTraits(.startsMediaSession)

        VStack(alignment: .leading, spacing: 8) {
          if !model.heard.isEmpty {
            Text("Duyduğum: \(model.heard)").foregroundStyle(.secondary)
          }
          Text(model.answer).font(.title2)
          ForEach(model.details, id: \.self) { Text($0).font(.title3) }
        }
        .frame(maxWidth: .infinity, alignment: .leading)

        helpButton
        gameButtons
        pageButtons

        if !model.clock.isEmpty {
          Text(model.clock)
            .font(.title.monospacedDigit())
            .accessibilityAddTraits(.updatesFrequently)
        }

        TextField("Ya da buraya yaz, örneğin At Fatsa üç", text: $typed)
          .textFieldStyle(.roundedBorder)
          .submitLabel(.send)
          .onSubmit {
            model.send(typed)
            typed = ""
          }

        BoardView(position: model.position, lastMove: model.lastMove)
      }
      .padding()
    }
    // İki parmakla çift dokunma, ekranın her yerinde dinlemeyi başlatır.
    .accessibilityAction(.magicTap) { model.talk() }
    .onAppear {
      // Fiziksel tahtada oynarken telefona dokunulmaz: ekran kapanırsa uygulama ve saat durur.
      UIApplication.shared.isIdleTimerDisabled = true
      model.prepareVoice()
      if settings.hasSeenIntro { model.start() }
      #if DEBUG
        showScene()
      #endif
    }
    .fullScreenCover(isPresented: .constant(!settings.hasSeenIntro)) {
      IntroView(model: model) {
        settings.hasSeenIntro = true
        model.start()
      }
    }
    .onChange(of: phase) { new in
      if new == .active {
        model.comeBack()
        model.returned()
      } else if new == .background { model.leave() }
    }
    .sheet(isPresented: $isChoosing) {
      NewGameView(choices: model.choices) { model.newGame($0) }
    }
    .sheet(item: $page, onDismiss: model.returned) { page in
      switch page {
      case .games: GamesView(model: model)
      case .help: HelpView()
      case .settings: SettingsView(model: model)
      case .menu: MenuView(model: model)
      case .subscription: SubscriptionView(model: model)
      }
    }
  }

  #if DEBUG
    /// Mağaza görüntüleri için (`ekran-resimleri.sh`): `-sahne oyun` ile açılınca o ekranı hazırlar.
    private func showScene() {
      guard let scene = UserDefaults.standard.string(forKey: "sahne") else { return }
      let game = ["beyaz", "üç", "Edirne dört", "At Fatsa üç"]
      switch scene {
      case "yeni": isChoosing = true
      case "yardim": page = .help
      case "ayarlar": page = .settings
      case "soru": Task { await model.play(game + ["en iyi üç hamle"]) }
      case "analiz": Task { await model.play(game + ["analiz", "geri"]) }
      default: Task { await model.play(game) }
      }
    }
  #endif

  /// Yanıttaki sorunu çözen ekranı açar.
  @ViewBuilder private var helpButton: some View {
    switch model.help {
    case .subscription?:
      Button(store.offer?.buttonTitle ?? "Aboneliği gör") { open(.subscription) }
        .buttonStyle(.borderedProminent).controlSize(.large)
    case .microphone?:
      Button("İzin sayfasını aç") { Links.openAppSettings() }
        .buttonStyle(.borderedProminent).controlSize(.large)
    case nil:
      EmptyView()
    }
  }

  private var gameButtons: some View {
    HStack {
      if model.isAnalysis {
        Button("Geri") { model.send("geri") }
        Button("İleri") { model.send("ileri") }
        Button("Oyuna dön") { model.send("oyuna dön") }
      } else {
        Button("Yeni oyun") { isChoosing = true }
        Button("Analiz") { model.send("analiz") }
        Button("Oyunu bitir", role: .destructive) { model.send("oyunu bitir") }
      }
    }
    .buttonStyle(.bordered)
    .controlSize(.large)
  }

  private var pageButtons: some View {
    VStack {
      HStack {
        Button("Oyunlarım") { open(.games) }
        Button("Nasıl oynanır") { open(.help) }
      }
      HStack {
        Button("Ayarlar") { open(.settings) }
        Button("Menü") { open(.menu) }
      }
    }
    .buttonStyle(.bordered)
    .controlSize(.large)
  }

  private func open(_ new: Page) {
    model.quiet()
    page = new
  }

  private var buttonTitle: String {
    switch model.state {
    case .idle, .speaking: return "Konuş"
    case .listening: return "Dinliyorum"
    case .thinking: return "Düşünüyorum"
    }
  }
}

/// Yeni oyunun ayarları; en son seçilenler hazır gelir.
struct NewGameView: View {
  @State var choices: Choices
  let start: (Choices) -> Void
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    NavigationStack {
      Form {
        Section {
          Picker("Renk", selection: $choices.side) {
            Text("Beyaz").tag(SideChoice.white)
            Text("Siyah").tag(SideChoice.black)
            Text("Rastgele").tag(SideChoice.random)
          }
          Picker("Seviye", selection: $choices.level) {
            ForEach(1..<9, id: \.self) { n in
              Text(n == 1 ? "1, en kolay" : n == 8 ? "8, en zor" : "\(n)")
            }
          }
          Picker("Süre", selection: $choices.minutes) {
            ForEach(options([0, 3, 5, 10, 15, 30, 60], choices.minutes), id: \.self) {
              Text($0 == 0 ? "Süresiz" : "\($0) dakika")
            }
          }
          if choices.minutes > 0 {
            Picker("Hamle başına ek", selection: $choices.increment) {
              ForEach(options([0, 2, 3, 5, 10, 30], choices.increment), id: \.self) {
                Text($0 == 0 ? "Yok" : "\($0) saniye")
              }
            }
          }
        }
        Section {
          Toggle("Biten oyunu kaydet", isOn: $choices.savesGame)
        }
        PreferenceSections(preferences: $choices.preferences)
        Button("Oyunu başlat") {
          start(choices)
          dismiss()
        }
        .font(.title2.bold())
      }
      .navigationTitle("Yeni oyun")
      .closable(dismiss, title: "Vazgeç", placement: .automatic)
    }
  }

  /// Sesle "yedi dakika" gibi listede olmayan bir süre seçilmiş olabilir.
  private func options(_ usual: [Int], _ chosen: Int) -> [Int] {
    Set(usual + [chosen]).sorted()
  }
}

struct BoardView: View {
  let position: Position
  let lastMove: Move?
  @ScaledMetric(relativeTo: .largeTitle) private var pieceSize: CGFloat = 34

  var body: some View {
    VStack(spacing: 0) {
      ForEach((0..<8).reversed(), id: \.self) { rank in
        HStack(spacing: 0) {
          ForEach(0..<8, id: \.self) { file in square(Square(file: file, rank: rank)) }
        }
      }
    }
    .aspectRatio(1, contentMode: .fit)
    .accessibilityElement(children: .contain)
    .accessibilityLabel("Tahta")
  }

  private func square(_ s: Square) -> some View {
    let piece = position[s]
    let isLast = s == lastMove?.from || s == lastMove?.to
    let base = (s.file + s.rank) % 2 == 0 ? Color.brown : Color(white: 0.9)
    // Taş büyük yazı ayarıyla büyür, karesine sığmazsa küçülür; karelerin boyunu değiştirmez.
    return (isLast ? Color.yellow : base).overlay {
      Text(piece.map(Self.symbol) ?? "")
        .font(.system(size: pieceSize))
        .lineLimit(1)
        .minimumScaleFactor(0.1)
        .foregroundStyle(.black)
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(
      Phrases.square(s) + ", "
        + (piece.map { "\(Phrases.name($0.side)) \(Phrases.name($0.kind))" } ?? "boş"))
  }

  private static func symbol(_ p: Piece) -> String {
    let symbols: [Kind: (String, String)] = [
      .king: ("♔", "♚"), .queen: ("♕", "♛"), .rook: ("♖", "♜"), .bishop: ("♗", "♝"),
      .knight: ("♘", "♞"), .pawn: ("♙", "♟"),
    ]
    let (white, black) = symbols[p.kind]!
    // U+FE0E: emoji değil, yazı biçimi.
    return (p.side == .white ? white : black) + "\u{FE0E}"
  }
}
