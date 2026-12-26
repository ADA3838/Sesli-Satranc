#if os(Linux) || os(macOS)
import Foundation
import XCTest
@testable import SatrancCekirdek

/// Bilgisayardaki gerçek Stockfish ile bir oyun. STOCKFISH=/yol/stockfish verilmezse atlanır.
private actor ProcessEngine: ChessEngine {
  let process = Process()
  let input = Pipe()
  let output = Pipe()
  var buffer = ""

  init(path: String) throws {
    process.executableURL = URL(fileURLWithPath: path)
    process.standardInput = input
    process.standardOutput = output
    try process.run()
  }

  func send(_ line: String) { input.fileHandleForWriting.write(Data((line + "\n").utf8)) }

  func readLine() throws -> String {
    while true {
      if let end = buffer.firstIndex(of: "\n") {
        let line = String(buffer[..<end])
        buffer.removeSubrange(...end)
        return line
      }
      let data = output.fileHandleForReading.availableData
      if data.isEmpty { throw EngineError.timeout }
      buffer += String(decoding: data, as: UTF8.self)
    }
  }

  func search(moves: [String], skill: Int, depth: Int?, milliseconds: Int, lines: Int)
    async throws -> EngineResult
  {
    send("setoption name Skill Level value \(skill)")
    send("setoption name MultiPV value \(lines)")
    send("position startpos" + (moves.isEmpty ? "" : " moves " + moves.joined(separator: " ")))
    send("go movetime \(milliseconds)" + (depth.map { " depth \($0)" } ?? ""))
    var collector = LineCollector()
    while true {
      let words = try readLine().split(separator: " ").map(String.init)
      if let i = words.firstIndex(of: "score"), i + 2 < words.count {
        func value(_ name: String) -> String { words[words.firstIndex(of: name)! + 1] }
        if words.contains("pv"), !words.contains("lowerbound"), !words.contains("upperbound") {
          let score = Int(words[i + 2])
          collector.add(
            depth: Int(value("depth"))!, rank: Int(value("multipv"))!,
            line: Line(
              move: value("pv"), centipawns: words[i + 1] == "cp" ? score : nil,
              mate: words[i + 1] == "mate" ? score : nil))
        }
      }
      if words.first == "bestmove" {
        return EngineResult(bestMove: words[1], lines: collector.lines)
      }
    }
  }

  func quit() {
    send("quit")
    process.waitUntilExit()
  }
}

final class StockfishTests: XCTestCase {
  func testWholeGame() async throws {
    guard let path = ProcessInfo.processInfo.environment["STOCKFISH"] else {
      throw XCTSkip("STOCKFISH verilmedi")
    }
    let engine = try ProcessEngine(path: path)
    let game = Game(engine: engine)
    var log: [String] = []
    func talk(_ text: String) async -> Reply {
      let r = await game.handle([text])
      log.append("> \(text)\n  \(r.text)")
      return r
    }
    _ = await talk("Yeni oyun, seviye beş, beyaz benim")
    var r = await talk("Edirne dört")
    r = await talk("Kim önde?")
    r = await talk("En iyi beş hamle")
    XCTAssertTrue(r.text.hasPrefix("En iyi 5 hamle. 1: "))
    r = await talk("En iyi hamle ne?")
    XCTAssertTrue(r.text.hasPrefix("En iyi 3 hamle. 1: "))
    // Kötü oyuncu: her seferinde ilk kurallı hamleyi, uygulamanın söyleyeceği biçimde söyler.
    for _ in 0..<60 where !r.position.legalMoves.isEmpty {
      let before = r.position
      r = await talk(Phrases.move(before.legalMoves[0], in: before))
      XCTAssertNotEqual(r.position, before, r.text)
    }
    XCTAssertTrue(r.position.legalMoves.isEmpty && r.position.isCheck, r.text)
    r = await talk("hatalarımı söyle")
    XCTAssertTrue(r.text.contains("hatalı hamle buldum"), r.text)
    await engine.quit()
    print(log.joined(separator: "\n"))
  }

  func testIncrementClockKeepsRunning() async throws {
    guard let path = ProcessInfo.processInfo.environment["STOCKFISH"] else {
      throw XCTSkip("STOCKFISH verilmedi")
    }
    let engine = try ProcessEngine(path: path)
    let game = Game(engine: engine)
    func talk(_ text: String) async -> Reply { await game.handle([text]) }
    // Eklemeli saat uzun oyunda da her hamleden sonra yeniden işler.
    var p = Preferences()
    (p.score, p.bestMoves, p.bestCount) = (.both, .both, 5)
    await game.setPreferences(p)
    var r = await talk("yeni oyun, seviye 1, beyaz, 3 dakika artı 2 saniye")
    for i in 0..<14 where !r.position.legalMoves.isEmpty {
      let before = r.position
      let best = await talk("en iyi tek hamle").text.dropFirst("En iyi hamle: ".count)
      r = await talk(best.split(separator: ".")[0].components(separatedBy: ", ").dropLast().joined(separator: ", "))
      if r.position == before || r.position.legalMoves.isEmpty || !r.text.contains("Rakip:") { break }
      XCTAssertTrue(r.shownDetails.contains { $0.hasPrefix("Puan: ") }, r.text)
      if r.text.contains("berabere") { break }
      let now = Date()
      await game.startClock(at: now)
      let (a, b) = (await game.clockTimes(at: now)!.player, await game.clockTimes(at: now + 4)!.player)
      XCTAssertEqual(a - b, 4, accuracy: 0.01, "\(i). hamleden sonra saat durdu")
    }
    await engine.quit()
  }
}
#endif
