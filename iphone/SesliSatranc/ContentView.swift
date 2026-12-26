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
    .onAppear { model.start() }
    .sheet(isPresented: $isChoosing) {
      NewGameView(level: model.level) { model.send($0) }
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

/// Renk, seviye ve süre seçimi. Seçilenler sesle söylenmiş gibi oyuna gönderilir.
struct NewGameView: View {
  @State private var level: Int
  private let start: (String) -> Void
  @State private var side = "beyaz"
  @State private var minutes = 0
  @State private var increment = 0
  @Environment(\.dismiss) private var dismiss

  init(level: Int, start: @escaping (String) -> Void) {
    _level = State(initialValue: level)
    self.start = start
  }

  var body: some View {
    NavigationStack {
      Form {
        Picker("Renk", selection: $side) {
          ForEach(["beyaz", "siyah", "rastgele"], id: \.self) { Text(Phrases.capitalized($0)) }
        }
        Picker("Seviye", selection: $level) {
          ForEach(1..<9, id: \.self) { n in
            Text(n == 1 ? "1, en kolay" : n == 8 ? "8, en zor" : "\(n)")
          }
        }
        Picker("Süre", selection: $minutes) {
          Text("Süresiz").tag(0)
          ForEach([3, 5, 10, 15, 30, 60], id: \.self) { Text("\($0) dakika") }
        }
        if minutes > 0 {
          Picker("Hamle başına ek", selection: $increment) {
            Text("Yok").tag(0)
            ForEach([2, 3, 5, 10, 30], id: \.self) { Text("\($0) saniye") }
          }
        }
        Button("Oyunu başlat") {
          let clock = minutes == 0 ? "süresiz" : "\(minutes) dakika artı \(increment) saniye"
          start("yeni oyun, seviye \(level), \(side), \(clock)")
          dismiss()
        }
        .font(.title2.bold())
      }
      .navigationTitle("Yeni oyun")
      .toolbar { Button("Vazgeç") { dismiss() } }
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
