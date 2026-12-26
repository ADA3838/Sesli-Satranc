import XCTest
@testable import SatrancCekirdek

final class ChessTests: XCTestCase {
  private func perft(_ p: Position, _ depth: Int) -> Int {
    let moves = p.legalMoves
    if depth == 1 { return moves.count }
    return moves.reduce(0) { $0 + perft(p.after($1), depth - 1) }
  }

  // Bilinen perft sayıları: hamle üretiminin eksiksiz ve doğru olduğunu gösterir.
  func testPerft() {
    XCTAssertEqual(perft(.start, 3), 8902)
    let kiwipete = "r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R w KQkq - 0 1"
    XCTAssertEqual(perft(Position(fen: kiwipete)!, 2), 2039)
    XCTAssertEqual(perft(Position(fen: "8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8 w - - 0 1")!, 4), 43238)
    XCTAssertEqual(
      perft(Position(fen: "r3k2r/Pppp1ppp/1b3nbN/nP6/BBP1P3/q4N2/Pp1P2PP/R2Q1RK1 w kq - 0 1")!, 3),
      9467)
    XCTAssertEqual(
      perft(Position(fen: "rnbq1k1r/pp1Pbppp/2p5/8/2B5/8/PPP1NnPP/RNBQK2R w KQ - 1 8")!, 3), 62379)
  }
}
