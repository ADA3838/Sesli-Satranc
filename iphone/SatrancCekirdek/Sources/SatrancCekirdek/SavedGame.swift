import Foundation

/// Yarım kalan oyun; uygulama kapansa da kaldığı yerden sürsün diye saklanır. Süreler saniyedir.
public struct SavedGame: Equatable, Sendable {
  public var side: Side
  public var level: Int
  public var moves: [String]
  public var control: TimeControl?
  public var playerLeft: Double
  public var engineLeft: Double

  public init(
    side: Side, level: Int, moves: [String], control: TimeControl? = nil, playerLeft: Double = 0,
    engineLeft: Double = 0
  ) {
    self.side = side
    self.level = level
    self.moves = moves
    self.control = control
    self.playerLeft = playerLeft
    self.engineLeft = engineLeft
  }

  /// "1|white|3|10|5|583.2|590.0|e2e4 e7e5"; süresiz oyunda dakika 0.
  public var encoded: String {
    [
      "1", side == .white ? "white" : "black", "\(level)", "\(control?.minutes ?? 0)",
      "\(control?.increment ?? 0)", "\(playerLeft)", "\(engineLeft)", moves.joined(separator: " "),
    ].joined(separator: "|")
  }

  /// Bozuk ya da tanınmayan kayıtta nil.
  public init?(encoded: String) {
    let f = encoded.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
    guard f.count == 8, f[0] == "1", f[1] == "white" || f[1] == "black",
      let level = Int(f[2]), (1...8).contains(level), let minutes = Int(f[3]),
      let increment = Int(f[4]), let playerLeft = Double(f[5]), let engineLeft = Double(f[6])
    else { return nil }
    self.init(
      side: f[1] == "white" ? .white : .black, level: level,
      moves: f[7].split(separator: " ").map(String.init),
      control: minutes > 0 ? TimeControl(minutes: minutes, increment: increment) : nil,
      playerLeft: playerLeft, engineLeft: engineLeft)
  }
}
