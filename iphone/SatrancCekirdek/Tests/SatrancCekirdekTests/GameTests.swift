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
    XCTAssertEqual(r.text, "Piyon Edirne dört. Rakip: Piyon Edirne beş.")
    XCTAssertEqual(r.spokenDetails, ["Açılış: Şah Piyonu Açılışı."])
    r = await game.handle(["at Fatsa üç"])
    XCTAssertEqual(r.text, "At Fatsa üç. Rakip: At Ceyhan altı.")
    XCTAssertTrue(r.shownDetails[0].hasPrefix("Açılış: Şah Atı Açılışı"), "\(r.shownDetails)")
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
    _ = await game.handle(["fasta dört"])
    r = await game.handle(["evet"])
    XCTAssertEqual(r.text, "Piyon Fatsa dört. Rakip: Piyon Edirne beş.")
  }

  func testCheckmateEndsGame() async {
    let game = Game(engine: FakeEngine("e7e5", "d8h4"))
    _ = await game.handle(["Piyon Fatsa üç"])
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
    XCTAssertEqual(r.text, "Yeni oyun, seviye 2, siyah sensin. Rakip: Piyon Denizli dört.")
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

  /// "At" duyulmadıysa piyon sessizce oynanmaz.
  func testMissedKnightIsAsked() async {
    func game() -> Game { Game(engine: FakeEngine("e7e5")) }
    var g = game()
    var r = await g.handle(["Fatsa 3"])
    XCTAssertEqual(r.text, "Fatsa üç: at mı, piyon mu?")
    XCTAssertTrue(r.isQuestion)
    XCTAssertEqual(r.position, .start)
    r = await g.handle(["tekrar söyle"])
    XCTAssertEqual(r.text, "Fatsa üç: at mı, piyon mu?")
    r = await g.handle(["evet"])
    XCTAssertEqual(r.text, "Fatsa üç: at mı, piyon mu?")
    r = await g.handle(["ad"])
    XCTAssertTrue(r.text.hasPrefix("At Fatsa üç. Rakip"), r.text)
    g = game()
    _ = await g.handle(["Fatsa 3"])
    r = await g.handle(["piyon"])
    XCTAssertTrue(r.text.hasPrefix("Piyon Fatsa üç. Rakip"), r.text)
    // Başka bir seçenekte "at" duyulmuş.
    g = game()
    r = await g.handle(["Fatsa 3", "at Fatsa 3"])
    XCTAssertEqual(r.text, "At Fatsa üç, doğru mu?")
    r = await g.handle(["evet"])
    XCTAssertTrue(r.text.hasPrefix("At Fatsa üç. Rakip"), r.text)
  }

  func testConfirmsMovesWhenChosen() async {
    let game = Game(engine: FakeEngine("e7e5"))
    var p = Preferences()
    p.confirmsMoves = true
    await game.setPreferences(p)
    var r = await game.handle(["at Fatsa üç"])
    XCTAssertEqual(r.text, "At Fatsa üç, doğru mu?")
    XCTAssertEqual(r.position, .start)
    r = await game.handle(["tekrar söyle"])
    XCTAssertTrue(r.isQuestion)
    r = await game.handle(["hayır"])
    XCTAssertEqual(r.position, .start)
    r = await game.handle(["Edirne dört"])
    r = await game.handle(["evet"])
    XCTAssertTrue(r.text.hasPrefix("Piyon Edirne dört. Rakip"), r.text)
  }

  func testDetailsFollowPreferences() async {
    func line(_ m: String, _ cp: Int) -> Line { Line(move: m, centipawns: cp) }
    let after = EngineResult(
      bestMove: "g1f3", lines: [line("g1f3", 30), line("f1c4", 20), line("d2d4", 10)])
    func play(_ change: (inout Preferences) -> Void) async -> Reply {
      let game = Game(engine: FakeEngine(results: [EngineResult(bestMove: "e7e5"), after]))
      var p = Preferences()
      p.opening = .off
      change(&p)
      await game.setPreferences(p)
      return await game.handle(["Edirne dört"])
    }
    let moves = "En iyi 3 hamle. 1: At Fatsa üç, +0,3. 2: Fil Ceyhan dört, +0,2. 3: Piyon Denizli dört, +0,1."
    var r = await play { $0.score = .both; $0.bestMoves = .text }
    XCTAssertEqual(r.shownDetails, ["Puan: +0,3.", moves])
    XCTAssertEqual(r.spokenDetails, ["Puan: +0,3."])
    r = await play { $0.score = .voice; $0.bestMoves = .voice }
    XCTAssertEqual(r.shownDetails, [])
    XCTAssertEqual(r.spokenDetails, ["Puan: +0,3.", moves])
    r = await play { _ in }
    XCTAssertEqual(r.shownDetails + r.spokenDetails, [])
    // Puan gelmezse hamleler yine tahtada kalır.
    let game = Game(engine: FakeEngine("e7e5"))
    var p = Preferences()
    p.score = .both
    await game.setPreferences(p)
    r = await game.handle(["Edirne dört"])
    XCTAssertEqual(r.text, "Piyon Edirne dört. Rakip: Piyon Edirne beş.")
    XCTAssertEqual(r.spokenDetails, ["Açılış: Şah Piyonu Açılışı."])
  }

  /// Oyun sürerken sorulan soru süreyi dondurmaz.
  func testClockRunsDuringQuestion() async {
    let t = Date()
    let game = Game(engine: FakeEngine("e7e5", "b8c6"))
    let first = await game.handle(
      ["yeni oyun beyaz benim seviye bir iki dakika artı 5 saniye"], heardAt: t)
    XCTAssertEqual(
      first.started, GameChoice(side: .white, level: 1, clock: TimeControl(minutes: 2, increment: 5)))
    _ = await game.handle(["Edirne dört"], heardAt: t)
    let r = await game.handle(["Fatsa üç"], heardAt: t)
    XCTAssertTrue(r.isQuestion)
    await game.startClock(at: t + 10)
    let times = await game.clockTimes(at: t + 30)
    XCTAssertEqual(times?.player, 100)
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

  /// Uygulama kapansa da oyun kaldığı yerden sürer.
  func testSavedGameContinues() async {
    let game = Game(engine: FakeEngine("e7e5", "b8c6"), level: 3)
    var saved = await game.saved()
    XCTAssertNil(saved)
    _ = await game.handle(["yeni oyun, seviye üç, beyaz benim, on dakika artı beş saniye"])
    _ = await game.handle(["Edirne dört"])
    saved = await game.saved()
    let text = saved!.encoded
    XCTAssertEqual(SavedGame(encoded: text), saved)
    let again = Game(engine: FakeEngine("b8c6"))
    var r = await again.welcome(SavedGame(encoded: text))
    XCTAssertEqual(
      r.text, "Yarım kalan oyunun var: seviye 3, beyaz sensin, 2. hamledesin. Devam edelim mi?")
    XCTAssertTrue(r.isQuestion)
    r = await again.handle(["evet"])
    XCTAssertEqual(r.text, "Rakibin son hamlesi: Piyon Edirne beş. Sıra sende.")
    r = await again.handle(["at Fatsa üç"])
    XCTAssertEqual(r.text, "At Fatsa üç. Rakip: At Ceyhan altı.")
    let times = await again.clockTimes()
    XCTAssertTrue((590...610).contains(times!.player))
    // Soruya yanıt yerine hamle de söylenebilir.
    let third = Game(engine: FakeEngine("b8c6"))
    _ = await third.welcome(SavedGame(encoded: text))
    r = await third.handle(["at Fatsa üç"])
    XCTAssertEqual(r.text, "At Fatsa üç. Rakip: At Ceyhan altı.")
    let fourth = Game(engine: FakeEngine())
    _ = await fourth.welcome(SavedGame(encoded: text))
    r = await fourth.handle(["hayır"])
    XCTAssertEqual(r.text, "Beyaz mı, siyah mı, rastgele mi?")
    XCTAssertEqual(r.position, .start)
  }

  func testBrokenSaveIsIgnored() async {
    for text in ["", "2|white|3|0|0|0|0|e2e4 e7e5", "1|white|9|0|0|0|0|e2e4 e7e5"] {
      XCTAssertNil(SavedGame(encoded: text), text)
    }
    for moves in ["e2e5 e7e5", "e2e4", "f2f3 e7e5 g2g4 d8h4", ""] {
      let r = await Game(engine: FakeEngine()).welcome(
        SavedGame(encoded: "1|white|3|0|0|0.0|0.0|\(moves)"))
      XCTAssertTrue(r.text.hasPrefix("Sesli satranç, rakibin Stockfish. Beyaz mı"), r.text)
      XCTAssertEqual(r.position, .start)
    }
  }

  /// Abonelik yoksa yeni oyun başlamaz, ama başlamış oyun bitene kadar oynanır.
  func testNewGameNeedsSubscription() async {
    let game = Game(engine: FakeEngine("e7e5", "b8c6"))
    await game.setCanStart(false)
    var r = await game.welcome()
    XCTAssertTrue(r.needsSubscription)
    r = await game.handle(["yeni oyun, seviye üç, beyaz benim"])
    XCTAssertTrue(r.needsSubscription)
    r = await game.handle(["Edirne dört"])
    XCTAssertTrue(r.needsSubscription)
    XCTAssertEqual(r.position, .start)
    r = await game.handle(["yardım"])
    XCTAssertFalse(r.needsSubscription)
    await game.setCanStart(true)
    r = await game.welcome()
    XCTAssertFalse(r.needsSubscription)
    _ = await game.handle(["beyaz"])
    _ = await game.handle(["bir"])
    _ = await game.handle(["Edirne dört"])
    await game.setCanStart(false)
    r = await game.handle(["at Fatsa üç"])
    XCTAssertEqual(r.text, "At Fatsa üç. Rakip: At Ceyhan altı.")
    r = await game.handle(["yeni oyun"])
    XCTAssertTrue(r.needsSubscription)
    XCTAssertEqual(r.position.fullmove, 3)
  }

  func testPriceSentence() {
    var offer = Offer(price: "₺49,99", period: .init(1, .month), trial: .init(1, .month))
    XCTAssertEqual(
      offer.sentence, "İlk ay ücretsiz. Sonra ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir.")
    XCTAssertEqual(offer.buttonTitle, "İlk ay ücretsiz dene")
    offer.trial = .init(2, .week)
    XCTAssertEqual(offer.buttonTitle, "İlk 14 gün ücretsiz dene")
    offer.trial = nil
    XCTAssertEqual(offer.sentence, "Ücreti ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir.")
    XCTAssertEqual(Offer.readable("49,99\u{A0}₺"), "49,99 TL")
  }

  /// Biten oyun bir kez bildirilir; geri alınıp yeniden bitirilirse yeniden.
  func testFinishedGameIsReportedOnce() async {
    let game = Game(engine: FakeEngine("e7e5", "d8h4", "d8h4"))
    var r = await game.handle(["Piyon Fatsa üç"])
    XCTAssertNil(r.finished)
    r = await game.handle(["Giresun dört"])
    let end = r.finished
    XCTAssertEqual(end?.moves, ["f2f3", "e7e5", "g2g4", "d8h4"])
    XCTAssertEqual(end?.result, "Mat oldun, oyunu Stockfish kazandı.")
    for text in ["tekrar söyle", "Edirne üç", "geri al"] {
      r = await game.handle([text])
      XCTAssertNil(r.finished, text)
    }
    r = await game.handle(["Giresun dört"])
    XCTAssertEqual(r.finished, end)
  }

  func testArchiveNumbersReplacesAndDeletes() throws {
    let file = FileManager.default.temporaryDirectory
      .appendingPathComponent(UUID().uuidString).appendingPathComponent("oyunlar.txt")
    func game(_ id: String, _ result: String = "Mat ettin, tebrikler!") -> FinishedGame {
      FinishedGame(side: .black, level: 3, moves: ["e2e4", "e7e5"], result: result, id: id)
    }
    var archive = GameArchive(file: file)
    XCTAssertEqual(try archive.save(game("a")), 1)
    XCTAssertEqual(try archive.save(game("b")), 2)
    XCTAssertEqual(try archive.save(game("c")), 3)
    XCTAssertEqual(try archive.save(game("b", "Oyunu bıraktın.")), 2)
    try archive.delete(id: "a")
    XCTAssertEqual(GameArchive(file: file).games, [game("b", "Oyunu bıraktın."), game("c")])
    XCTAssertNil(FinishedGame(encoded: "1|x|white|3|Pat|e2e5"))
    XCTAssertNil(FinishedGame(encoded: "1|y|white|3|Pat|"))
  }

  func testReplayCommands() {
    func of(_ text: String, _ isSettled: Bool = false) -> ReplayCommand? {
      ReplayCommand.of([text], isSettled: isSettled)
    }
    XCTAssertEqual(of("Sıradaki hamle"), .next)
    XCTAssertEqual(of("tamam şimdi sıra daki hamleyi söyle"), .next)
    XCTAssertNil(of("sıradaki"), "söz bitmeden konuşulmaz")
    XCTAssertEqual(of("sıradaki", true), .next)
    XCTAssertEqual(of("bir önceki hamle"), .previous)
    XCTAssertEqual(of("tekrar"), .again)
    XCTAssertNil(ReplayCommand.of([], isSettled: true))
    for own in ["1. hamle. Beyaz: Piyon Edirne dört, +0,3.", "Sesle ilerle", "Durdur", "Kapat"] {
      XCTAssertNil(of(own, true), own)
    }
  }

  /// Her yarım hamlede puan, yalnız oyuncunun yanlışında yorum; her konum bir kez aranır.
  func testAnalystNamesMistakes() async throws {
    let analyst = Analyst(
      engine: FakeEngine(results: [
        EngineResult(bestMove: "e7e5", centipawns: -200),
        EngineResult(bestMove: "e2e4", centipawns: 300),
        EngineResult(bestMove: "b1c3", centipawns: 30),
        EngineResult(bestMove: "d8h4", mate: 1),
      ]),
      game: FinishedGame(
        side: .white, level: 2, moves: ["f2f3", "e7e5", "g2g4", "d8h4"], result: "Mat oldun."))
    var text = try await analyst.text(at: 1)
    XCTAssertEqual(
      text,
      "1. hamle. Beyaz: Piyon Fatsa üç, +2,0. Bu zayıf bir hamleydi. Daha iyisi: Piyon Edirne dört. "
        + "Siyah: Piyon Edirne beş, +0,3.")
    for _ in 0..<2 {
      text = try await analyst.text(at: 2)
      XCTAssertEqual(
        text,
        "2. hamle. Beyaz: Piyon Giresun dört, siyah 1 hamlede mat ediyor. Bu ciddi bir hataydı. "
          + "Daha iyisi: At Ceyhan üç. Siyah: Vezir Hatay dört, şah mat. Mat oldun.")
    }
  }

  /// Bir hamlede beyazın ve siyahın hamlesi birlikte okunur.
  func testReplayStepsThroughMoves() {
    var mate = Replay(
      FinishedGame(
        side: .white, level: 2, moves: ["f2f3", "e7e5", "g2g4", "d8h4"],
        result: "Mat oldun, oyunu Stockfish kazandı."))
    XCTAssertEqual(mate.text, "Başlangıç. Beyaz sendin, seviye 2.")
    mate.go(to: 1)
    XCTAssertEqual(mate.text, "1. hamle. Beyaz: Piyon Fatsa üç. Siyah: Piyon Edirne beş.")
    mate.go(to: 99)
    XCTAssertTrue(mate.isAtEnd)
    XCTAssertEqual(
      mate.text,
      "2. hamle. Beyaz: Piyon Giresun dört. Siyah: Vezir Hatay dört, şah mat. Mat oldun, oyunu Stockfish kazandı."
    )
    // Beyazın son hamlesiyle biten oyun
    var odd = Replay(
      FinishedGame(
        side: .black, level: 1, moves: ["e2e4", "e7e5", "g1f3"], result: "Oyunu bıraktın."))
    odd.go(to: 2)
    XCTAssertEqual(odd.text, "2. hamle. Beyaz: At Fatsa üç. Oyunu bıraktın.")
    XCTAssertEqual(odd.lastMove?.uci, "g1f3")
  }
}
