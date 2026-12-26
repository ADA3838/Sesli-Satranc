import Foundation

/// Biten ve saklanan oyun. id: aynı oyun geri alınıp yeniden bitirilirse eskisinin yerine geçsin diye.
public struct FinishedGame: Equatable, Sendable, Identifiable {
  public var side: Side
  public var level: Int
  public var moves: [String]
  public var result: String
  public var id: String

  public init(side: Side, level: Int, moves: [String], result: String, id: String = "") {
    self.side = side
    self.level = level
    self.moves = moves
    self.result = result
    self.id = id
  }

  /// "1|kimlik|white|3|Mat ettin, tebrikler!|e2e4 e7e5"; bir satır.
  public var encoded: String {
    let plain = result.components(separatedBy: CharacterSet(charactersIn: "|\r\n"))
      .joined(separator: " ")
    return [
      "1", id, side == .white ? "white" : "black", "\(level)", plain, moves.joined(separator: " "),
    ].joined(separator: "|")
  }

  /// Bozuk ya da oynanamayan kayıtta nil.
  public init?(encoded line: String) {
    let f = line.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
    guard f.count == 6, f[0] == "1", f[2] == "white" || f[2] == "black", let level = Int(f[3])
    else { return nil }
    self.init(
      side: f[2] == "white" ? .white : .black, level: level,
      moves: f[5].split(separator: " ").map(String.init), result: f[4], id: f[1])
    if Replay.positions(of: self) == nil { return nil }
  }
}

/// Oyunlarım: eskiden yeniye. Listedeki yeri oyunun numarasıdır; biri silinince sonrakiler bir öne geçer.
public struct GameArchive {
  private let file: URL
  public private(set) var games: [FinishedGame]

  public init(file: URL) {
    self.file = file
    let text = (try? String(contentsOf: file, encoding: .utf8)) ?? ""
    games = text.split(separator: "\n").compactMap { FinishedGame(encoded: String($0)) }
  }

  /// Kimliği aynı olan varsa onun yerine, yoksa sona koyar. Oyunun numarasını döndürür.
  public mutating func save(_ game: FinishedGame) throws -> Int {
    var new = games
    let at = new.firstIndex { $0.id == game.id }
    if let at { new[at] = game } else { new.append(game) }
    try write(new)
    return (at ?? new.count - 1) + 1
  }

  public mutating func delete(id: String) throws { try write(games.filter { $0.id != id }) }

  private mutating func write(_ new: [FinishedGame]) throws {
    try FileManager.default.createDirectory(
      at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
    // atomically: yarıda kesilirse eski liste bozulmaz.
    try new.map { $0.encoded + "\n" }.joined().write(to: file, atomically: true, encoding: .utf8)
    games = new
  }
}

/// Saklanan oyunu hamle hamle gezer; bir hamle, beyazın ve siyahın o sıradaki hamlesidir.
public struct Replay {
  private let game: FinishedGame
  private let positions: [Position]
  private let moves: [Move]
  /// Kaçıncı hamledeyiz; 0: başlangıç.
  public private(set) var number = 0

  public init(_ game: FinishedGame) {
    self.game = game
    positions = Self.positions(of: game) ?? [.start]
    moves = game.moves.compactMap { Move(uci: $0) }
  }

  public var count: Int { positions.count / 2 }
  public var isAtEnd: Bool { number == count }
  private var index: Int { min(number * 2, positions.count - 1) }
  public var position: Position { positions[index] }
  public var lastMove: Move? { index == 0 ? nil : moves[index - 1] }

  public mutating func go(to new: Int) { number = min(max(new, 0), count) }

  /// Bu hamledeki yarım hamleler.
  var halves: Range<Int> { max(0, number * 2 - 2)..<index }

  /// "3. hamle. Beyaz: Fil Bolu beş. Siyah: Piyon Ankara altı." Sonda oyunun nasıl bittiği de söylenir.
  public var text: String { text(notes: [:]) }

  /// notes: yarım hamlenin arkasına, nokta yerine eklenecek söz.
  func text(notes: [Int: String]) -> String {
    if number == 0 {
      return "Başlangıç. \(Phrases.capitalized(Phrases.name(game.side))) sendin, seviye \(game.level)."
    }
    let both = halves.map { i -> String in
      let side = Phrases.capitalized(Phrases.name(positions[i].turn))
      return "\(side): \(Phrases.move(moves[i], in: positions[i]))\(notes[i] ?? ".")"
    }
    return "\(number). hamle. \(both.joined(separator: " "))" + (isAtEnd ? " \(game.result)" : "")
  }

  /// nil: hamlelerden biri kurala uymuyor ya da hiç hamle yok.
  static func positions(of game: FinishedGame) -> [Position]? {
    var all = [Position.start]
    for uci in game.moves {
      guard let last = all.last, let move = Move(uci: uci), last.legalMoves.contains(move)
      else { return nil }
      all.append(last.after(move))
    }
    return all.count > 1 ? all : nil
  }
}
