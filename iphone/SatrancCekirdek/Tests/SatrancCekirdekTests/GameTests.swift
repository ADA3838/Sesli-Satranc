import XCTest
@testable import SatrancCekirdek

private actor Script {
  var replies: [EngineResult]
  init(_ replies: [EngineResult]) { self.replies = replies }
  func next() throws -> EngineResult {
    if replies.isEmpty { throw EngineError.timeout }
    return replies.removeFirst()
  }
}

private struct FakeEngine: ChessEngine {
  let script: Script
  init(_ moves: String...) { script = Script(moves.map { EngineResult(bestMove: $0) }) }
  init(results: [EngineResult]) { script = Script(results) }
  func search(moves: [String], skill: Int, depth: Int?, milliseconds: Int, lines: Int)
    async throws -> EngineResult
  { try await script.next() }
}

final class GameTests: XCTestCase {
  func testPlaysAndReplies() async {
    let game = Game(engine: FakeEngine("e7e5", "b8c6"))
    var r = await game.handle(["Edirne dört"])
    XCTAssertEqual(r.text, "Piyon Edirne dört. Rakip: Piyon Edirne beş. Açılış: Şah Piyonu Açılışı.")
    r = await game.handle(["at Fatsa üç"])
    XCTAssertEqual(r.text, "At Fatsa üç. Rakip: At Ceyhan altı. Açılış: Şah Atı Açılışı.")
    r = await game.handle(["son hamle"])
    XCTAssertEqual(r.text, "Rakip: At Ceyhan altı.")
    r = await game.handle(["Ceyhan altıda ne var"])
    XCTAssertEqual(r.text, "Ceyhan altı: siyah at.")
    r = await game.handle(["geri al"])
    XCTAssertEqual(
      r.text, "Hamleni geri aldım. Rakibin son hamlesi: Piyon Edirne beş. Sıra sende.")
    XCTAssertEqual(r.position.squares(of: Piece(.white, .knight)).map(\.name), ["b1", "g1"])
  }

  /// Emin olunmayan hamle sorulmadan oynanmaz.
  func testUncertainMoveIsConfirmed() async {
    let game = Game(engine: FakeEngine("e7e5"))
    var r = await game.handle(["fil Bolu beş", "Bolu dört"])
    XCTAssertEqual(r.text, "Piyon Bolu dört, doğru mu?")
    XCTAssertTrue(r.isQuestion)
    XCTAssertEqual(r.position, .start)
    r = await game.handle(["hayır"])
    XCTAssertEqual(r.position, .start)
    _ = await game.handle(["fasta üç"])
    r = await game.handle(["evet"])
    XCTAssertEqual(r.text, "Piyon Fatsa üç. Rakip: Piyon Edirne beş. Açılış: Barnes Açılışı.")
  }

  func testCheckmateEndsGame() async {
    let game = Game(engine: FakeEngine("e7e5", "d8h4"))
    _ = await game.handle(["Fatsa üç"])
    var r = await game.handle(["Giresun dört"])
    XCTAssertEqual(
      r.text,
      "Piyon Giresun dört. Rakip: Vezir Hatay dört, şah mat. Mat oldun, oyunu Stockfish kazandı.")
    r = await game.handle(["Edirne üç"])
    XCTAssertEqual(r.position.turn, .white)
    XCTAssertTrue(r.text.hasPrefix("Mat oldun"))
  }

  func testEngineFailureLeavesBoardUntouched() async {
    let game = Game(engine: FakeEngine())
    let r = await game.handle(["Edirne dört"])
    XCTAssertEqual(r.position, .start)
    XCTAssertTrue(r.text.hasPrefix("Stockfish yanıt vermedi"))
  }

  func testNewGameAsksAndPlaysBlack() async {
    let game = Game(engine: FakeEngine("e7e5", "d2d4"))
    _ = await game.handle(["Edirne dört"])
    var r = await game.handle(["yeni oyun siyah benim seviye iki"])
    XCTAssertTrue(r.isQuestion)
    r = await game.handle(["evet"])
    XCTAssertEqual(r.text, "Yeni oyun, seviye 2, siyah sensin. Rakip: Piyon Denizli dört. Açılış: Vezir Piyonu Açılışı.")
    XCTAssertEqual(r.position.turn, .black)
    r = await game.handle(["geri al"])
    XCTAssertEqual(r.text, "Geri alınacak hamle yok.")
  }

  /// Puan Lichess'teki gibi hep beyazın gözündendir.
  func testScoresFromWhitesSide() async {
    for (result, text) in [
      (EngineResult(bestMove: "e2e4", centipawns: 34), "+0,3."),
      (EngineResult(bestMove: "e2e4", centipawns: -215), "−2,2."),
      (EngineResult(bestMove: "e2e4", centipawns: 3), "0,0."),
      (EngineResult(bestMove: "e2e4", mate: 2), "Beyaz 2 hamlede mat ediyor."),
    ] {
      let r = await Game(engine: FakeEngine(results: [result])).handle(["kim önde"])
      XCTAssertEqual(r.text, text)
    }
    let game = Game(
      engine: FakeEngine(results: [
        EngineResult(bestMove: "e2e4"), EngineResult(bestMove: "e7e5", centipawns: 120),
        EngineResult(bestMove: "e7e5", mate: -3),
      ]))
    _ = await game.handle(["siyah benim, yeni oyun, seviye iki"])
    var r = await game.handle(["kim önde"])
    XCTAssertEqual(r.text, "−1,2.")
    r = await game.handle(["kim önde"])
    XCTAssertEqual(r.text, "Beyaz 3 hamlede mat ediyor.")
    XCTAssertEqual(Phrases.spoken("−1,2, +0,3"), "eksi 1,2, artı 0,3")
  }

  func testListsBestMoves() async {
    var c = LineCollector()
    c.add(depth: 9, rank: 1, line: Line(move: "g1f3", centipawns: 50))
    c.add(depth: 8, rank: 2, line: Line(move: "d2d4", centipawns: 28))
    c.add(depth: 8, rank: 1, line: Line(move: "e2e4", centipawns: 34))
    let game = Game(engine: FakeEngine(results: [EngineResult(bestMove: "e2e4", lines: c.lines)]))
    let r = await game.handle(["en iyi iki hamle"])
    XCTAssertEqual(
      r.text, "En iyi 2 hamle. 1: Piyon Edirne dört, +0,3. 2: Piyon Denizli dört, +0,3.")
  }

  func testUnclearAnswerKeepsQuestion() async {
    let game = Game(engine: FakeEngine("e7e5"))
    _ = await game.handle(["Edirne dört"])
    _ = await game.handle(["oyunu bitir"])
    var r = await game.handle(["ebet"])
    XCTAssertEqual(r.text, "Oyunu bitireyim mi?")
    XCTAssertTrue(r.isQuestion)
    r = await game.handle(["ebet", "evet"])
    XCTAssertTrue(r.text.hasPrefix("Oyun bitti."), r.text)
  }

  /// Anlaşılmayan söz hamleden sonra konuşma başlatmaz ve tahtayı değiştirmez.
  func testUnclearSpeechStaysQuiet() async {
    let game = Game(engine: FakeEngine("e7e5"))
    let played = await game.handle(["Edirne dört"])
    for heard in [[], ["hava çok güzel"]] {
      let r = await game.handle(heard)
      XCTAssertTrue(r.isUnclear)
      XCTAssertEqual(r.text, played.text)
      XCTAssertEqual(r.position, played.position)
    }
  }

  func testEndsGame() async {
    let game = Game(engine: FakeEngine("e7e5", "e7e5"))
    for answer in ["evet", "bitir", "eminim"] {
      _ = await game.handle(["Edirne dört"])
      var r = await game.handle(["oyunu yarıda bırakmak istiyorum"])
      XCTAssertEqual(r.text, "Oyunu bitireyim mi?")
      r = await game.handle([answer])
      XCTAssertTrue(r.text.hasPrefix("Oyun bitti."), r.text)
      if answer == "bitir" { break }
      r = await game.handle(["yeni oyun beyaz benim seviye bir"])
      XCTAssertEqual(r.position, .start)
    }
  }

  func testAsksSideAndLevel() async {
    let game = Game(engine: FakeEngine("e2e4", "d2d4"), level: 4)
    var r = await game.welcome()
    XCTAssertTrue(r.isQuestion)
    r = await game.handle(["siyah"])
    XCTAssertEqual(r.text, "Kaçıncı seviye? Bir en kolay, sekiz en zor.")
    r = await game.handle(["on"])
    XCTAssertEqual(r.text, "Seviye birden sekize kadar olabilir. Kaçıncı seviye?")
    r = await game.handle(["altıncı seviye"])
    XCTAssertTrue(r.text.hasPrefix("Yeni oyun, seviye 6, siyah sensin. Rakip: Piyon Edirne dört."))
    XCTAssertEqual(r.level, 6)
    _ = await game.handle(["yeni oyun on dakika artı beş"])
    r = await game.handle(["evet"])
    XCTAssertTrue(r.isQuestion)
    r = await game.handle(["yeni oyun on dakika"])
    XCTAssertEqual(r.text, "Beyaz mı, siyah mı, rastgele mi?")
    r = await game.handle(["aynı"])
    r = await game.handle(["aynı"])
    XCTAssertTrue(
      r.text.hasPrefix("Yeni oyun, seviye 6, siyah sensin. Süre 10 dakika. Rakip: Piyon"), r.text)
  }

  func testRandomSideStarts() async {
    let r = await Game(engine: FakeEngine("e2e4")).handle(["yeni oyun rastgele seviye bir"])
    XCTAssertTrue(r.text.hasPrefix("Yeni oyun, seviye 1, "), r.text)
    XCTAssertEqual(r.position == .start, r.text.contains("beyaz sensin"))
  }

  func testAnalysisWalksAndBranches() async {
    let game = Game(
      engine: FakeEngine(
        results: [EngineResult(bestMove: "e7e5"), EngineResult(bestMove: "b8c6")]
          + Array(repeating: EngineResult(bestMove: "e2e4", centipawns: 30), count: 9)))
    _ = await game.handle(["Edirne dört"])
    let live = await game.handle(["at Fatsa üç"])
    var r = await game.handle(["geri"])
    XCTAssertEqual(r.text, "İleri geri gitmek için önce analiz de.")
    r = await game.handle(["analiz"])
    XCTAssertTrue(r.isAnalysis)
    XCTAssertTrue(r.text.hasSuffix("2. hamle, siyah: At Ceyhan altı. +0,3."), r.text)
    r = await game.handle(["geri"])
    XCTAssertEqual(r.text, "2. hamle, beyaz: At Fatsa üç. −0,3.")
    r = await game.handle(["at Fatsa altı"])
    XCTAssertEqual(r.text, "2. hamle, siyah: At Fatsa altı. +0,3.")
    r = await game.handle(["ileri"])
    XCTAssertEqual(r.text, "Zaten sondasın.")
    r = await game.handle(["başa dön"])
    XCTAssertEqual(r.text, "Başlangıç konumu. +0,3.")
    r = await game.handle(["birinci hamleye git"])
    XCTAssertEqual(r.text, "1. hamle, beyaz: Piyon Edirne dört. −0,3.")
    r = await game.handle(["hangi açılış"])
    XCTAssertEqual(r.text, "Açılış: Şah Piyonu Açılışı.")
    r = await game.handle(["oyuna dön"])
    XCTAssertEqual(r.text, "Oyuna döndün. Sıra sende.")
    XCTAssertEqual(r.position, live.position)
    XCTAssertFalse(r.isAnalysis)
  }

  func testClockRunsOnlyOnPlayersTurn() async {
    let t = Date()
    let game = Game(engine: FakeEngine("e7e5", "b8c6"))
    _ = await game.handle(["yeni oyun beyaz benim seviye bir iki dakika artı 5 saniye"], heardAt: t)
    await game.startClock(at: t)
    var times = await game.clockTimes(at: t + 60)
    XCTAssertEqual(times?.player, 120, "ilk hamle beklenir")
    _ = await game.handle(["Edirne dört"], heardAt: t + 60)
    await game.startClock(at: t + 70)
    times = await game.clockTimes(at: t + 90)
    XCTAssertEqual(times?.player, 100)
    var r = await game.handle(["ne kadar sürem kaldı"], heardAt: t + 90)
    XCTAssertTrue(r.text.hasPrefix("Senin 1 dakika 40 saniye"), r.text)
    await game.startClock(at: t + 200)
    let early = await game.tick(at: t + 220)
    XCTAssertNil(early)
    let warning = await game.tick(at: t + 245)
    XCTAssertEqual(warning, .warning("1 dakika kaldı."))
    let again = await game.tick(at: t + 246)
    XCTAssertNil(again)
    _ = await game.handle(["at Fatsa üç"], heardAt: t + 250)
    times = await game.clockTimes(at: t + 999)
    XCTAssertEqual(times?.player, 55)
    await game.startClock(at: t + 300)
    guard case .flag(let lost) = await game.tick(at: t + 356) else { return XCTFail("süre bitmedi") }
    XCTAssertEqual(lost.text, "Süren bitti, oyunu Stockfish kazandı.")
    r = await game.handle(["Denizli dört"])
    XCTAssertTrue(r.text.hasPrefix("Süren bitti"), r.text)
  }

  func testOpeningNames() {
    var positions = [Position.start]
    for m in ["e2e4", "c7c5", "g1f3", "d7d6", "d2d4", "c5d4", "f3d4", "g8f6", "b1c3", "g7g6"] {
      positions.append(positions.last!.after(Move(uci: m)!))
    }
    XCTAssertEqual(Opening.find(in: positions)?.name, "Sicilya Savunması, Ejderha Varyantı")
    XCTAssertEqual(Opening.find(in: positions)?.family, "Sicilya Savunması")
    XCTAssertNil(Opening.find(in: [.start]))
  }
}
