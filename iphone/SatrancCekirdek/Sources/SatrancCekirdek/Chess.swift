// Satranç kuralları: tahta, yasal hamleler, mat ve beraberlik.

public enum Side: Int, Sendable {
  case white, black
  public var other: Side { self == .white ? .black : .white }
}

public enum Kind: Character, CaseIterable, Sendable {
  case pawn = "p", knight = "n", bishop = "b", rook = "r", queen = "q", king = "k"
}

public struct Piece: Equatable, Hashable, Sendable {
  public let side: Side
  public let kind: Kind
  public init(_ side: Side, _ kind: Kind) {
    self.side = side
    self.kind = kind
  }
}

/// 0 = a1, 7 = h1, 63 = h8.
public struct Square: Equatable, Hashable, Sendable {
  public let index: Int
  public var file: Int { index & 7 }
  public var rank: Int { index >> 3 }
  public init(index: Int) { self.index = index }
  public init(file: Int, rank: Int) { index = rank * 8 + file }
  public init?(_ name: String) {
    let c = Array(name.utf8)
    guard c.count == 2, (97...104).contains(c[0]), (49...56).contains(c[1]) else { return nil }
    self.init(file: Int(c[0]) - 97, rank: Int(c[1]) - 49)
  }
  public var name: String { "\(Array("abcdefgh")[file])\(rank + 1)" }

  func offset(_ df: Int, _ dr: Int) -> Square? {
    let f = file + df, r = rank + dr
    guard (0..<8).contains(f), (0..<8).contains(r) else { return nil }
    return Square(file: f, rank: r)
  }
}

public struct Move: Equatable, Hashable, Sendable {
  public let from: Square
  public let to: Square
  public let promotion: Kind?
  public init(from: Square, to: Square, promotion: Kind? = nil) {
    self.from = from
    self.to = to
    self.promotion = promotion
  }
  /// "e2e4", "e7e8q"
  public init?(uci: String) {
    let s = Array(uci)
    guard s.count == 4 || s.count == 5,
      let from = Square(String(s[0..<2])), let to = Square(String(s[2..<4]))
    else { return nil }
    self.init(from: from, to: to, promotion: s.count == 5 ? Kind(rawValue: s[4]) : nil)
  }
  public var uci: String { from.name + to.name + (promotion.map { String($0.rawValue) } ?? "") }
}

public struct Position: Equatable, Sendable {
  public private(set) var board: [Piece?]
  public private(set) var turn: Side
  /// K, Q, k, q
  private var castling: [Bool]
  private var enPassant: Square?
  public private(set) var halfmoves: Int
  public private(set) var fullmove: Int

  public static let start = Position(
    fen: "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1")!

  public init?(fen: String) {
    let parts = fen.split(separator: " ").map(String.init)
    guard parts.count >= 4 else { return nil }
    board = Array(repeating: nil, count: 64)
    let rows = parts[0].split(separator: "/")
    guard rows.count == 8 else { return nil }
    for (i, row) in rows.enumerated() {
      var file = 0
      for ch in row {
        if let skip = ch.wholeNumberValue {
          file += skip
        } else {
          guard file < 8, let kind = Kind(rawValue: Character(ch.lowercased())) else { return nil }
          board[(7 - i) * 8 + file] = Piece(ch.isUppercase ? .white : .black, kind)
          file += 1
        }
      }
      guard file == 8 else { return nil }
    }
    turn = parts[1] == "b" ? .black : .white
    castling = "KQkq".map { parts[2].contains($0) }
    enPassant = Square(parts[3])
    halfmoves = parts.count > 4 ? Int(parts[4]) ?? 0 : 0
    fullmove = parts.count > 5 ? Int(parts[5]) ?? 1 : 1
  }

  public subscript(_ square: Square) -> Piece? { board[square.index] }

  public func squares(of piece: Piece) -> [Square] {
    (0..<64).filter { board[$0] == piece }.map(Square.init(index:))
  }

  /// "rnbq.../... w KQkq": FEN'in ilk üç alanı.
  public var placementKey: String {
    let rows = (0..<8).reversed().map { rank -> String in
      var row = ""
      var empty = 0
      for file in 0..<8 {
        if let p = board[rank * 8 + file] {
          if empty > 0 { row += "\(empty)" }
          empty = 0
          let s = String(p.kind.rawValue)
          row += p.side == .white ? s.uppercased() : s
        } else {
          empty += 1
        }
      }
      return empty > 0 ? row + "\(empty)" : row
    }
    let rights = zip("KQkq", castling).filter(\.1).map { String($0.0) }.joined()
    return "\(rows.joined(separator: "/")) \(turn == .white ? "w" : "b") "
      + (rights.isEmpty ? "-" : rights)
  }

  /// Tekrar sayımı için: taşlar, sıra, rok hakları ve oynanabilir geçerken alma.
  public var repetitionKey: String {
    let pieces = board.map { p -> String in
      guard let p else { return "." }
      let s = String(p.kind.rawValue)
      return p.side == .white ? s.uppercased() : s
    }.joined()
    let ep = legalMoves.contains(where: isEnPassant) ? enPassant!.name : "-"
    return "\(pieces)\(turn.rawValue)\(castling)\(ep)"
  }

  // MARK: Saldırılar

  private static let knightSteps = [
    (1, 2), (2, 1), (2, -1), (1, -2), (-1, -2), (-2, -1), (-2, 1), (-1, 2),
  ]
  private static let straight = [(1, 0), (-1, 0), (0, 1), (0, -1)]
  private static let diagonal = [(1, 1), (1, -1), (-1, 1), (-1, -1)]

  public func isAttacked(_ sq: Square, by side: Side) -> Bool {
    let dr = side == .white ? -1 : 1
    for df in [-1, 1] {
      if let s = sq.offset(df, dr), self[s] == Piece(side, .pawn) { return true }
    }
    for (df, dr) in Self.knightSteps {
      if let s = sq.offset(df, dr), self[s] == Piece(side, .knight) { return true }
    }
    for (dirs, kind) in [(Self.straight, Kind.rook), (Self.diagonal, Kind.bishop)] {
      for (df, dr) in dirs {
        var step = 1
        while let s = sq.offset(df * step, dr * step) {
          if let p = self[s] {
            if p.side == side, p.kind == kind || p.kind == .queen || (p.kind == .king && step == 1) {
              return true
            }
            break
          }
          step += 1
        }
      }
    }
    return false
  }

  public func isInCheck(_ side: Side) -> Bool {
    guard let king = squares(of: Piece(side, .king)).first else { return false }
    return isAttacked(king, by: side.other)
  }

  public var isCheck: Bool { isInCheck(turn) }

  // MARK: Hamleler

  public var legalMoves: [Move] {
    pseudoMoves.filter { move in
      var next = self
      next.apply(move)
      return !next.isInCheck(turn)
    }
  }

  private var pseudoMoves: [Move] {
    var moves: [Move] = []
    for i in 0..<64 {
      guard let p = board[i], p.side == turn else { continue }
      let from = Square(index: i)
      switch p.kind {
      case .pawn: addPawnMoves(from, to: &moves)
      case .knight: addSteps(from, Self.knightSteps, slides: false, to: &moves)
      case .bishop: addSteps(from, Self.diagonal, slides: true, to: &moves)
      case .rook: addSteps(from, Self.straight, slides: true, to: &moves)
      case .queen: addSteps(from, Self.straight + Self.diagonal, slides: true, to: &moves)
      case .king:
        addSteps(from, Self.straight + Self.diagonal, slides: false, to: &moves)
        addCastling(from, to: &moves)
      }
    }
    return moves
  }

  private func addSteps(
    _ from: Square, _ dirs: [(Int, Int)], slides: Bool, to moves: inout [Move]
  ) {
    for (df, dr) in dirs {
      var step = 1
      while let s = from.offset(df * step, dr * step) {
        if let p = self[s] {
          if p.side != turn { moves.append(Move(from: from, to: s)) }
          break
        }
        moves.append(Move(from: from, to: s))
        if !slides { break }
        step += 1
      }
    }
  }

  private func addPawnMoves(_ from: Square, to moves: inout [Move]) {
    let dr = turn == .white ? 1 : -1
    func add(_ to: Square) {
      if to.rank == 0 || to.rank == 7 {
        for k in [Kind.queen, .rook, .bishop, .knight] {
          moves.append(Move(from: from, to: to, promotion: k))
        }
      } else {
        moves.append(Move(from: from, to: to))
      }
    }
    if let one = from.offset(0, dr), self[one] == nil {
      add(one)
      if from.rank == (turn == .white ? 1 : 6), let two = from.offset(0, 2 * dr), self[two] == nil {
        add(two)
      }
    }
    for df in [-1, 1] {
      guard let s = from.offset(df, dr) else { continue }
      if let p = self[s] {
        if p.side != turn { add(s) }
      } else if s == enPassant {
        add(s)
      }
    }
  }

  private func addCastling(_ king: Square, to moves: inout [Move]) {
    let rank = turn == .white ? 0 : 7
    let base = turn == .white ? 0 : 2
    guard king == Square(file: 4, rank: rank), !isAttacked(king, by: turn.other) else { return }
    func empty(_ files: [Int]) -> Bool {
      files.allSatisfy { self[Square(file: $0, rank: rank)] == nil }
    }
    func safe(_ files: [Int]) -> Bool {
      files.allSatisfy { !isAttacked(Square(file: $0, rank: rank), by: turn.other) }
    }
    let rook = Piece(turn, .rook)
    if castling[base], self[Square(file: 7, rank: rank)] == rook, empty([5, 6]), safe([5, 6]) {
      moves.append(Move(from: king, to: Square(file: 6, rank: rank)))
    }
    if castling[base + 1], self[Square(file: 0, rank: rank)] == rook, empty([1, 2, 3]), safe([2, 3])
    {
      moves.append(Move(from: king, to: Square(file: 2, rank: rank)))
    }
  }

  public func isCastling(_ move: Move) -> Bool {
    self[move.from]?.kind == .king && abs(move.from.file - move.to.file) == 2
  }

  public func isEnPassant(_ move: Move) -> Bool {
    self[move.from]?.kind == .pawn && move.to == enPassant && move.from.file != move.to.file
  }

  /// Hamleyle alınan taş, yoksa nil.
  public func captured(by move: Move) -> Kind? {
    isEnPassant(move) ? .pawn : self[move.to]?.kind
  }

  /// Hamlenin yasal olduğunu varsayar.
  public mutating func apply(_ move: Move) {
    guard let piece = self[move.from] else { return }
    let capture = captured(by: move) != nil
    if isEnPassant(move) {
      board[Square(file: move.to.file, rank: move.from.rank).index] = nil
    }
    if isCastling(move) {
      let short = move.to.file == 6
      let rookFrom = Square(file: short ? 7 : 0, rank: move.from.rank)
      board[Square(file: short ? 5 : 3, rank: move.from.rank).index] = self[rookFrom]
      board[rookFrom.index] = nil
    }
    board[move.from.index] = nil
    board[move.to.index] = move.promotion.map { Piece(piece.side, $0) } ?? piece

    for sq in [move.from.index, move.to.index] {
      switch sq {
      case 4: castling[0] = false; castling[1] = false
      case 60: castling[2] = false; castling[3] = false
      case 7: castling[0] = false
      case 0: castling[1] = false
      case 63: castling[2] = false
      case 56: castling[3] = false
      default: break
      }
    }
    enPassant = nil
    if piece.kind == .pawn, abs(move.from.rank - move.to.rank) == 2 {
      enPassant = Square(file: move.from.file, rank: (move.from.rank + move.to.rank) / 2)
    }
    halfmoves = piece.kind == .pawn || capture ? 0 : halfmoves + 1
    if turn == .black { fullmove += 1 }
    turn = turn.other
  }

  public func after(_ move: Move) -> Position {
    var next = self
    next.apply(move)
    return next
  }

  public var isInsufficientMaterial: Bool {
    let others = board.compactMap { $0 }.filter { $0.kind != .king }
    return others.isEmpty
      || (others.count == 1 && (others[0].kind == .bishop || others[0].kind == .knight))
  }
}
