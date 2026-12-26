import SatrancCekirdek
import SwiftUI

@main
struct SesliSatrancApp: App {
  var body: some Scene {
    WindowGroup { ContentView() }
  }
}

struct ContentView: View {
  @StateObject private var model = AppModel()
  @State private var typed = ""
  @State private var isChoosing = false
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
      model.start()
    }
    .onChange(of: phase) { new in
      if new == .active { model.comeBack() } else if new == .background { model.leave() }
    }
    .sheet(isPresented: $isChoosing) {
      NewGameView(choices: model.choices) { model.newGame($0) }
    }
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
        Section("Her hamleden sonra") {
          DeliveryPicker(title: "Artı eksi puanı", selection: $choices.preferences.score)
          DeliveryPicker(title: "En iyi hamleler", selection: $choices.preferences.bestMoves)
          if choices.preferences.bestMoves != .off {
            Picker("Kaç hamle", selection: $choices.preferences.bestCount) {
              ForEach([3, 5], id: \.self) { Text("En iyi \($0) hamle") }
            }
          }
          DeliveryPicker(title: "Açılış adı", selection: $choices.preferences.opening)
        }
        Section {
          Toggle("Hamlemi oynamadan önce sor", isOn: $choices.preferences.confirmsMoves)
        }
        Button("Oyunu başlat") {
          start(choices)
          dismiss()
        }
        .font(.title2.bold())
      }
      .navigationTitle("Yeni oyun")
      .toolbar { Button("Vazgeç") { dismiss() } }
    }
  }

  /// Sesle "yedi dakika" gibi listede olmayan bir süre seçilmiş olabilir.
  private func options(_ usual: [Int], _ chosen: Int) -> [Int] {
    Set(usual + [chosen]).sorted()
  }
}

/// Kapalı, yalnız yazı, yalnız ses ya da ikisi. VoiceOver'da satırda yukarı ya da aşağı kaydırılarak değişir.
struct DeliveryPicker: View {
  let title: String
  @Binding var selection: Delivery

  var body: some View {
    Picker(title, selection: $selection) {
      ForEach(Delivery.allCases, id: \.self) { Text($0.title) }
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(title)
    .accessibilityValue(selection.title)
    .accessibilityAdjustableAction { direction in
      let all = Delivery.allCases
      let next = all.firstIndex(of: selection)! + (direction == .increment ? 1 : -1)
      if all.indices.contains(next) { selection = all[next] }
    }
  }
}

struct BoardView: View {
  let position: Position
  let lastMove: Move?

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
    return ZStack {
      isLast ? Color.yellow : base
      Text(piece.map(Self.symbol) ?? "")
        .font(.system(size: 34))
        .minimumScaleFactor(0.5)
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
