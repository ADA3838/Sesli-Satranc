/// Stockfish'in bir hamle için verdiği puan.
public struct Line: Sendable, Equatable {
  public var move: String
  /// Sırası gelenin gözünden, 100 = bir piyon.
  public var centipawns: Int?
  public var mate: Int?
  public init(move: String, centipawns: Int? = nil, mate: Int? = nil) {
    self.move = move
    self.centipawns = centipawns
    self.mate = mate
  }
}

/// Arama sürerken gelen satırları toplar. Satırlar sırasız gelebilir.
public struct LineCollector: Sendable {
  private var byDepth: [Int: [Int: Line]] = [:]
  public init() {}

  public mutating func add(depth: Int, rank: Int, line: Line) {
    byDepth[depth, default: [:]][rank] = line
  }

  /// En çok satırı olan derinliklerin en derini: iki derinlik karışırsa aynı hamle iki kez çıkar.
  public var lines: [Line] {
    let most = byDepth.values.map(\.count).max() ?? 0
    let deepest = byDepth.filter { $0.value.count == most }.keys.max()
    return deepest.map { byDepth[$0]!.sorted { $0.key < $1.key }.map(\.value) } ?? []
  }
}
