// Tahtayı ve hamleleri Türkçe cümleye çevirir.

import Foundation

public enum Phrases {
  static let numbers = ["bir", "iki", "üç", "dört", "beş", "altı", "yedi", "sekiz"]
  static let fromNumbers = [
    "birden", "ikiden", "üçten", "dörtten", "beşten", "altıdan", "yediden", "sekizden",
  ]

  public static func name(_ kind: Kind) -> String {
    switch kind {
    case .king: return "şah"
    case .queen: return "vezir"
    case .rook: return "kale"
    case .bishop: return "fil"
    case .knight: return "at"
    case .pawn: return "piyon"
    }
  }

  public static func name(_ side: Side) -> String { side == .white ? "beyaz" : "siyah" }

  static func file(_ index: Int) -> String { capitalized(Turkish.fileWords[index][0]) }

  /// "Fatsa üç"
  public static func square(_ s: Square) -> String { "\(file(s.file)) \(numbers[s.rank])" }

  static func from(_ s: Square) -> String { "\(file(s.file)) \(fromNumbers[s.rank])" }

  public static func capitalized(_ text: String) -> String {
    guard let first = text.first else { return text }
    return (first == "i" ? "İ" : first.uppercased()) + text.dropFirst()
  }

  /// "At Fatsa üç", "At alır Edirne beş, şah"
  public static func move(_ m: Move, in p: Position) -> String {
    var text: String
    if p.isCastling(m) {
      text = m.to.file == 6 ? "Kısa rok" : "Uzun rok"
    } else {
      let kind = p[m.from]?.kind ?? .pawn
      let rivals = p.legalMoves.filter {
        $0.to == m.to && $0.from != m.from && p[$0.from]?.kind == kind
      }
      text = capitalized(name(kind))
      let takes = p.captured(by: m) != nil
      if !rivals.isEmpty || (kind == .pawn && takes) { text += " \(from(m.from))" }
      if takes { text += " alır" }
      text += " \(square(m.to))"
      if let promoted = m.promotion { text += ", \(name(promoted)) oldu" }
    }
    let next = p.after(m)
    if next.isCheck { text += next.legalMoves.isEmpty ? ", şah mat" : ", şah" }
    return text
  }

  public static func list(_ squares: [Square]) -> String {
    squares.map(square).joined(separator: ", ")
  }

  /// "Beyaz: şah Giresun bir. Vezir Denizli bir. ..."
  public static func pieces(of side: Side, in p: Position, only: Kind? = nil) -> String {
    let order: [Kind] = [.king, .queen, .rook, .bishop, .knight, .pawn]
    let parts = order.filter { only == nil || $0 == only }.compactMap { kind -> String? in
      let squares = p.squares(of: Piece(side, kind))
      return squares.isEmpty ? nil : "\(name(kind)) \(list(squares))"
    }
    if parts.isEmpty { return "\(capitalized(name(side))): yok." }
    return "\(capitalized(name(side))): " + parts.joined(separator: ". ") + "."
  }

  /// "4 dakika 12 saniye"
  public static func time(_ seconds: Double) -> String {
    let total = Int(seconds.rounded(.down))
    let parts = [(total / 60, "dakika"), (total % 60, "saniye")].filter { $0.0 > 0 }
    return parts.isEmpty ? "0 saniye" : parts.map { "\($0.0) \($0.1)" }.joined(separator: " ")
  }

  /// 124 → "+1,2"
  public static func score(_ centipawns: Int) -> String {
    let tenths = (abs(centipawns) + 5) / 10
    let sign = tenths == 0 ? "" : centipawns > 0 ? "+" : "−"
    return "\(sign)\(tenths / 10),\(tenths % 10)"
  }

  /// Lichess'teki gibi hep beyazın gözünden: "+1,2" beyaz, "−1,2" siyah önde. turn: puanlanan konumda sırası gelen.
  public static func score(_ line: Line, turn: Side) -> String {
    let sign = turn == .white ? 1 : -1
    if let mate = line.mate {
      return "\(name(mate * sign > 0 ? Side.white : Side.black)) \(abs(mate)) hamlede mat ediyor"
    }
    return score((line.centipawns ?? 0) * sign)
  }

  /// drop: hamlenin düşürdüğü kazanma olasılığı. Eşit konumda 5 yaklaşık yarım, 10 bir, 15 bir buçuk piyondur.
  public static func verdict(_ drop: Double) -> String? {
    if drop >= 15 { return "ciddi bir hataydı" }
    if drop >= 10 { return "bir hataydı" }
    return drop >= 5 ? "zayıf bir hamleydi" : nil
  }

  /// Ekrandaki metnin seslendirilecek biçimi: "+1,2" → "artı 1,2"
  public static func spoken(_ text: String) -> String {
    text.replacingOccurrences(of: "+", with: "artı ").replacingOccurrences(of: "−", with: "eksi ")
  }
}

extension Turkish {
  /// Ses tanımaya önceden bildirilen kalıplar; Apple 100'den azını öneriyor. Başta o an
  /// oynanabilecek hamleler: "At Fatsa üç" bütün olarak beklenirse kısa "at" sözü daha az kaçar.
  public static func expectedPhrases(in position: Position) -> [String] {
    let moves = position.legalMoves.map { m -> (Kind, String) in
      if position.isCastling(m) { return (.king, m.to.file == 6 ? "kısa rok" : "uzun rok") }
      let kind = position[m.from]!.kind
      let square = Phrases.square(m.to)
      return (kind, kind == .pawn ? square : "\(Phrases.name(kind)) \(square)")
    }
    let knights = moves.filter { $0.0 == .knight }.map(\.1)
    let others = moves.filter { $0.0 != .knight }.map(\.1)
    let commands = [
      "at", "piyon", "evet", "hayır", "tekrar söyle", "son hamle", "geri al", "tahtayı oku",
      "beyaz taşlar", "siyah taşlar", "en iyi üç hamle", "en iyi beş hamle", "kim önde", "ne var",
      "taşlarım nerede", "yeni oyun", "seviye", "beyaz benim", "siyah benim", "rastgele", "analiz",
      "ileri", "geri", "oyuna dön", "hangi açılış", "sürem", "dakika", "hatalarım", "oyunu bitir",
      "alır", "yardım",
    ]
    var seen: Set<String> = []
    return Array((knights + commands + others).filter { seen.insert($0).inserted }.prefix(99))
  }
}
