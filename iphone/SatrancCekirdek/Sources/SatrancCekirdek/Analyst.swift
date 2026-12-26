import Foundation

/// Saklanan oyunu dinlerken söylenebilenler.
public enum ReplayCommand: Sendable {
  case next, previous, again

  public static let expected = ["sıradaki hamle", "sonraki hamle", "önceki hamle", "tekrar"]
  private static let words: [(String, ReplayCommand)] = [
    ("sıradaki", .next), ("sonraki", .next), ("önceki", .previous), ("tekrar", .again),
  ]

  /// isSettled: kişi sustu. Susmadan "sıradaki" yetmez, yoksa uygulama "hamle" sözünün üstüne konuşur.
  public static func of(_ texts: [String], isSettled: Bool) -> ReplayCommand? {
    for text in texts {
      // Ses tanıma "sıra daki" diye ayırabilir; boşluklara bakılmaz.
      let said = Turkish.tokens(text).joined()
      let found = words.compactMap { word, command in
        said.range(of: word, options: .backwards).map { (at: $0, command: command) }
      }
      guard let last = found.max(by: { $0.at.lowerBound < $1.at.lowerBound }) else { continue }
      if isSettled || last.command == .again || said[last.at.upperBound...].hasPrefix("hamle") {
        return last.command
      }
    }
    return nil
  }
}

/// Saklanan oyunu Stockfish'le yorumlar: her hamlenin puanı, oyuncunun yanlışları ve daha iyisi.
public actor Analyst {
  public static let failure = "Stockfish yanıt vermedi, puanı söyleyemiyorum."

  private let engine: any ChessEngine
  private let game: FinishedGame
  private let positions: [Position]
  private let moves: [Move]
  /// Önceden başlatılan arama ikinci kez yapılmasın diye aramanın kendisi saklanır.
  private var searches: [Int: Task<EngineResult, Error>] = [:]

  public init(engine: any ChessEngine, game: FinishedGame) {
    self.engine = engine
    self.game = game
    positions = Replay.positions(of: game) ?? [.start]
    moves = game.moves.compactMap { Move(uci: $0) }
  }

  /// "3. hamle. Beyaz: Fil Bolu beş, +0,3. Bu bir hataydı. Daha iyisi: ... Siyah: ..."
  public func text(at number: Int) async throws -> String {
    var replay = Replay(game)
    replay.go(to: number)
    var notes: [Int: String] = [:]
    for i in replay.halves { notes[i] = try await note(i) }
    return replay.text(notes: notes)
  }

  /// nil: oyun o konumda bitmiştir.
  private func result(at i: Int) async throws -> EngineResult? {
    if positions[i].legalMoves.isEmpty { return nil }
    let search: Task<EngineResult, Error>
    if let known = searches[i] {
      search = known
    } else {
      let (engine, line) = (engine, Array(game.moves.prefix(i)))
      search = Task {
        try await engine.search(moves: line, skill: 20, depth: nil, milliseconds: 400, lines: 1)
      }
      searches[i] = search
    }
    do {
      return try await search.value
    } catch {
      searches[i] = nil
      throw error
    }
  }

  private func note(_ i: Int) async throws -> String {
    let next = positions[i + 1]
    let after = try await result(at: i + 1)
    let score = (after?.lines.first.map { ", \(Phrases.score($0, turn: next.turn))" } ?? "") + "."
    guard positions[i].turn == game.side, let before = try await result(at: i),
      let best = Move(uci: before.bestMove), best != moves[i],
      positions[i].legalMoves.contains(best)
    else { return score }
    let left = after.map { 100 - $0.winChance } ?? (next.isCheck ? 100 : 50)
    guard let verdict = Phrases.verdict(before.winChance - left) else { return score }
    return "\(score) Bu \(verdict). Daha iyisi: \(Phrases.move(best, in: positions[i]))."
  }
}
