import XCTest
@testable import SatrancCekirdek

final class TurkishTests: XCTestCase {
  private func uci(_ text: String, _ fen: String? = nil) -> String {
    let p = fen.map { Position(fen: $0)! } ?? .start
    switch Turkish.move(text, in: p) {
    case .legal(let m, let uncertain): return m.uci + (uncertain ? "?" : "")
    case .ambiguous(let ms): return "ambiguous:" + ms.map(\.uci).sorted().joined(separator: ",")
    case .illegal: return "illegal"
    case .notAMove: return "none"
    }
  }

  func testPlainMoves() {
    for (text, expected) in [
      ("Edirne dört", "e2e4"), ("edirne 4", "e2e4"), ("Edirne 4.", "e2e4"), ("E4", "e2e4"),
      ("e 4", "e2e4"), ("EDİRNE DÖRT", "e2e4"), ("Edirne dörde", "e2e4"),
      ("Edirne 4'e", "e2e4"), ("Edirne ikiden Edirne dörde", "e2e4"),
      ("Edirne 2'den Edirne 4'e oyna", "e2e4"), ("Edirne iki dört", "e2e4"), ("e2e4", "e2e4"),
      ("e2 e4", "e2e4"), ("At Fatsa üç", "g1f3"), ("at f3", "g1f3"), ("atı Fatsa 3'e", "g1f3"),
      ("at Fatsa'ya", "none"), ("Piyon Denizli dört", "d2d4"), ("de dört", "d2d4"),
      ("ge üç", "g2g3"), ("Giresun birdeki at Fatsa üç", "g1f3"), ("Hatay altı", "illegal"),
      ("fasta 3", "ambiguous:f2f3,g1f3"), ("Fil Bolu beş", "illegal"), ("at alır Fatsa üç", "illegal"),
      ("Cide 4", "c2c4"), ("Çanakkale dört", "c2c4"), ("Ankara dört", "a2a4"),
      ("Fatsa üç at", "ambiguous:f2f3,g1f3"), ("Fatsa üç", "ambiguous:f2f3,g1f3"),
      ("piyon Fatsa üç", "f2f3"), ("ad Fatsa 3", "g1f3?"), ("hat f3", "g1f3?"), ("atfatsa 3", "g1f3?"),
      ("atf3", "g1f3?"), ("ad Edirne 4", "e2e4"), ("Hatay dört", "h2h4"), ("merhaba nasılsın", "none"),
    ] { XCTAssertEqual(uci(text), expected, text) }
  }

  func testCastlingCapturesPromotion() {
    let castle = "r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1"
    XCTAssertEqual(uci("kısa rok", castle), "e1g1")
    XCTAssertEqual(uci("Uzun rok yap", castle), "e1c1")
    XCTAssertEqual(uci("rok", castle), "ambiguous:e1c1,e1g1")
    XCTAssertEqual(uci("kısa rok"), "illegal")
    let capture = "4k3/8/8/3p4/4P1P1/8/8/4K3 w - - 0 1"
    XCTAssertEqual(uci("Edirne alır Denizli beş", capture), "e4d5")
    XCTAssertEqual(uci("Denizli beş", capture), "e4d5")
    XCTAssertEqual(uci("piyon yedi Denizli beşi", "4k3/3p4/2P5/8/8/8/8/4K3 w - - 0 1"), "illegal")
    XCTAssertEqual(uci("piyon Denizli yediyi alır", "4k3/3p4/2P5/8/8/8/8/4K3 w - - 0 1"), "c6d7")
    let promote = "8/P6k/8/8/8/8/8/K7 w - - 0 1"
    XCTAssertEqual(uci("Ankara sekiz", promote), "a7a8q")
    XCTAssertEqual(uci("Ankara sekiz vezir", promote), "a7a8q")
    XCTAssertEqual(uci("Ankara sekiz at", promote), "a7a8n")
    XCTAssertEqual(uci("Ankara yediden Ankara sekize kale", promote), "a7a8r")
  }

  func testAmbiguityAndGuess() {
    let knights = "4k3/8/8/8/8/5N2/8/1N2K3 w - - 0 1"
    XCTAssertEqual(uci("at Denizli iki", knights), "ambiguous:b1d2,f3d2")
    XCTAssertEqual(uci("Bolu at Denizli iki", knights), "b1d2")
    XCTAssertEqual(uci("Fatsa üçteki at Denizli iki", knights), "f3d2")
    let options = [Move(uci: "b1d2")!, Move(uci: "f3d2")!]
    let p = Position(fen: knights)!
    XCTAssertEqual(Turkish.narrow(options, with: "Bolu birdeki", in: p), [options[0]])
    XCTAssertEqual(Turkish.narrow(options, with: "Fatsa", in: p), [options[1]])
    // Taş söylenmedi, piyon gidemiyor: tek seçenek varsa bile sorulur.
    XCTAssertEqual(uci("Fatsa beş", "4k3/8/8/8/7N/8/8/4K3 w - - 0 1"), "h4f5?")
  }

  /// Uygulamanın kendi söylediği her hamleyi geri anlaması gerekir.
  func testEverySpokenMoveIsUnderstood() {
    var seed: UInt64 = 7
    func next(_ n: Int) -> Int {
      seed = seed &* 6364136223846793005 &+ 1442695040888963407
      return Int((seed >> 33) % UInt64(n))
    }
    var checked = 0
    for _ in 0..<25 {
      var p = Position.start
      for ply in 0..<80 {
        let legal = p.legalMoves
        if legal.isEmpty { break }
        for m in legal where ply % 4 == 0 || m.promotion != nil {
          let spoken = Phrases.move(m, in: p)
          XCTAssertEqual(Turkish.move(spoken, in: p), .legal(m, uncertain: false), spoken)
          XCTAssertNil(Turkish.command(spoken), spoken)
          checked += 1
        }
        p.apply(legal[next(legal.count)])
      }
    }
    XCTAssertGreaterThan(checked, 5_000)
  }

  func testMicrophoneClosesSoonAfterMove() {
    func pause(_ text: String, answer: Bool = false) -> Double {
      Turkish.pauseBeforeClosing(after: text, in: .start, isAnswer: answer)
    }
    XCTAssertEqual(pause("At Fatsa üç"), 0.5)
    XCTAssertEqual(pause("evet"), 0.5)
    XCTAssertEqual(pause("en iyi"), 1.2)
    XCTAssertEqual(pause("At Fatsa"), 2)
    XCTAssertEqual(pause("dört"), 2)
    XCTAssertEqual(pause("Fatsa üç"), 0.7)
    XCTAssertEqual(pause("piyon", answer: true), 0.7)
    let expected = Turkish.expectedPhrases(in: .start)
    XCTAssertTrue(expected.contains("at Fatsa üç") && expected.count < 100)
    XCTAssertEqual(pause("dört", answer: true), 0.7)
  }

  func testCommands() {
    let cases: [(String, Command?)] = [
      ("yeni oyun", .newGame(level: nil, side: nil, clock: nil)),
      ("Yeni oyun, seviye beş, siyah benim", .newGame(level: 5, side: .black, clock: nil)),
      ("Seviye 3 beyaz benim", .newGame(level: 3, side: .white, clock: nil)),
      ("yeni oyun rastgele", .newGame(level: nil, side: .random, clock: nil)),
      ("siyah", .side(.black)), ("rastgele olsun", .side(.random)),
      ("yeni oyun on dakika", .newGame(level: nil, side: nil, clock: .timed(.init(minutes: 10)))),
      ("yeni oyun seviye üç on beş dakika artı on saniye siyah benim",
       .newGame(level: 3, side: .black, clock: .timed(.init(minutes: 15, increment: 10)))),
      ("5+3 oynayalım", .newGame(level: nil, side: nil, clock: .timed(.init(minutes: 5, increment: 3)))),
      ("10 dakikalık oyun", .newGame(level: nil, side: nil, clock: .timed(.init(minutes: 10)))),
      ("yeni oyun, seviye 3, siyah, süresiz", .newGame(level: 3, side: .black, clock: .untimed)),
      ("yeni oyun, seviye 3, rastgele, 3 dakika artı 0 saniye",
       .newGame(level: 3, side: .random, clock: .timed(.init(minutes: 3)))),
      ("süresiz oyun", .newGame(level: nil, side: nil, clock: .untimed)),
      ("kaç dakikam kaldı", .clock), ("ne kadar sürem kaldı", .clock), ("saat", .clock),
      ("hangi açılış bu", .opening), ("analiz", .analysis), ("analiz tahtasını aç", .analysis),
      ("oyuna dön", .leaveAnalysis), ("analizden çık", .leaveAnalysis),
      ("ileri", .step(1)), ("üç hamle geri", .step(-3)), ("bir önceki hamle", .step(-1)),
      ("başa dön", .goToStart), ("sona git", .goToEnd), ("on ikinci hamleye git", .goToMove(12)),
      ("12. hamleye git", .goToMove(12)), ("aynı kalsın", .same),

      ("seviye yedi", .setLevel(7)), ("üçüncü seviye", .setLevel(3)),
      ("En iyi hamle ne?", .bestMoves(3)), ("en iyi 5 hamle", .bestMoves(5)),
      ("en iyi üç hamleyi söyle", .bestMoves(3)), ("en iyi tek hamle", .bestMoves(1)),
      ("oyunu bitir", .resign), ("oyunu yarıda bırakmak istiyorum", .resign),
      ("oyundan çık", .resign), ("eminim", .yes), ("Kim önde", .evaluate),
      ("Bolu dörtte ne var", .squareInfo(Square("b4")!)), ("b4'te ne var", .squareInfo(Square("b4")!)),
      ("atlarım nerede", .whereIs(kind: .knight, mine: true)),
      ("rakibin veziri nerede", .whereIs(kind: .queen, mine: false)),
      ("kaleler nerede", .whereIs(kind: .rook, mine: nil)),
      ("taşlarım nerede", .whereIs(kind: nil, mine: true)),
      ("tahtayı oku", .readBoard), ("son hamle neydi", .lastMove), ("son beş hamle", .history),
      ("geri al", .takeBack), ("hatalarımı söyle", .review), ("tekrar et", .repeatLast),
      ("son sözü bir daha söyle", .repeatLast), ("kaçırdım", .repeatLast), ("rakip ne oynadı", .lastMove),
      ("beyaz taşlar", .pieces(.white, nil)), ("siyah taşları oku", .pieces(.black, nil)),
      ("siyah atlar nerede", .pieces(.black, .knight)), ("taşları oku", .whereIs(kind: nil, mine: nil)),
      ("sıra kimde", .whoseTurn), ("yardım", .help), ("terk ediyorum", .resign),
      ("evet", .yes), ("hayır", .no), ("Edirne dört", nil), ("kısa rok", nil),
    ]
    for (text, expected) in cases { XCTAssertEqual(Turkish.command(text), expected, text) }
  }
}
