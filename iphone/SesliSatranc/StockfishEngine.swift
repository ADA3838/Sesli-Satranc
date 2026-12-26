import ChessKitEngine
import Foundation
import SatrancCekirdek

/// Telefonun içindeki Stockfish'i çekirdeğin istediği biçimde sunar.
actor StockfishEngine: ChessEngine {
  enum Failure: Error { case networksMissing, didNotStart }

  private static let networks = [
    ("EvalFile", "nn-1111cefa1111"), ("EvalFileSmall", "nn-37f18f62d772"),
  ]

  private var engine: Engine?
  private var waiter: CheckedContinuation<EngineResult, Error>?
  private var searchID = 0
  private var lastSearch: Task<Void, Never>?
  private var hasAnswered = false
  private var collector = LineCollector()

  /// Ağ dosyalarını yüklemek biraz sürer; uygulama açılınca çağrılır.
  func start() async throws {
    if engine != nil { return }
    // Ağ dosyası yoksa Stockfish ilk hamlede bütün uygulamayı kapatır.
    let paths = Self.networks.compactMap { option, file in
      Bundle.main.path(forResource: file, ofType: "nnue").map { (option, $0) }
    }
    guard paths.count == Self.networks.count else { throw Failure.networksMissing }

    let engine = Engine(type: .stockfish)
    await engine.start(coreCount: 1)
    for _ in 0..<100 where await !engine.isRunning {
      try await Task.sleep(nanoseconds: 100_000_000)
    }
    guard await engine.isRunning, let responses = await engine.responseStream else {
      throw Failure.didNotStart
    }
    for (option, path) in paths {
      await engine.send(command: .setoption(id: option, value: path))
    }
    Task { [weak self] in
      for await response in responses { await self?.receive(response) }
    }
    self.engine = engine
  }

  func search(moves: [String], skill: Int, depth: Int?, milliseconds: Int, lines: Int)
    async throws -> EngineResult
  {
    // Oyun ve Oyunlarım aynı Stockfish'i kullanır: ikinci arama birincinin bitmesini bekler.
    let previous = lastSearch
    let search = Task { () async throws -> EngineResult in
      if let previous { await previous.value }
      return try await searchNow(moves, skill, depth, milliseconds, lines)
    }
    lastSearch = Task { _ = try? await search.value }
    return try await search.value
  }

  private func searchNow(
    _ moves: [String], _ skill: Int, _ depth: Int?, _ milliseconds: Int, _ lines: Int
  ) async throws -> EngineResult {
    try await start()
    do {
      return try await run(moves, skill, depth, milliseconds, lines)
    } catch EngineError.timeout {
      // Paket, parçalı gelen "bestmove" satırını kaçırabiliyor: durdur ve bir kez daha dene.
      await engine?.send(command: .stop)
      try await Task.sleep(nanoseconds: 500_000_000)
      return try await run(moves, skill, depth, milliseconds, lines)
    }
  }

  private func run(_ moves: [String], _ skill: Int, _ depth: Int?, _ milliseconds: Int, _ lines: Int)
    async throws -> EngineResult
  {
    guard let engine else { throw Failure.didNotStart }
    // Önceki derin analizden kalanlar zayıf seviyeyi güçlendirmesin.
    if skill < 20 { await engine.send(command: .setoption(id: "Clear Hash")) }
    await engine.send(command: .setoption(id: "Skill Level", value: "\(skill)"))
    await engine.send(command: .setoption(id: "MultiPV", value: "\(lines)"))
    await engine.send(command: .position(.startpos, moves: moves.isEmpty ? nil : moves))
    searchID += 1
    collector = LineCollector()
    let id = searchID
    return try await withCheckedThrowingContinuation { continuation in
      waiter = continuation
      Task { await engine.send(command: .go(depth: depth, movetime: milliseconds)) }
      Task { [weak self] in
        // İlk aramada veri dosyaları da yüklenir; sonrakilerde uzun bekleme oyunu donmuş gösterir.
        let slack = await self?.hasAnswered == true ? 1500 : 4000
        try? await Task.sleep(nanoseconds: UInt64(milliseconds + slack) * 1_000_000)
        await self?.timeOut(id)
      }
    }
  }

  private func timeOut(_ id: Int) {
    guard id == searchID, let waiter else { return }
    self.waiter = nil
    waiter.resume(throwing: EngineError.timeout)
  }

  private func receive(_ response: EngineResponse) async {
    guard waiter != nil else { return }
    switch response {
    case .info(let info):
      // Alt ya da üst sınır olan puanlar kesin değildir.
      guard let score = info.score, score.lowerbound != true, score.upperbound != true,
        let depth = info.depth, let move = info.pv?.first
      else { return }
      collector.add(
        depth: depth, rank: info.multipv ?? 1,
        line: Line(move: move, centipawns: score.cp.map { Int($0) }, mate: score.mate))
    case .bestmove(let move, _):
      // Son puan satırı az sonra gelebilir.
      let id = searchID
      Task { [weak self] in
        try? await Task.sleep(nanoseconds: 50_000_000)
        await self?.finish(id, move)
      }
    default: break
    }
  }

  private func finish(_ id: Int, _ move: String) {
    guard id == searchID, let waiter else { return }
    self.waiter = nil
    hasAnswered = true
    waiter.resume(returning: EngineResult(bestMove: move, lines: collector.lines))
  }
}
