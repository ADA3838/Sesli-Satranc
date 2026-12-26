package satranc

import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertTrue
import org.junit.Assert.fail
import org.junit.Assume.assumeTrue
import org.junit.Test

/** Bilgisayardaki gerçek Stockfish ile. STOCKFISH=/yol/stockfish verilmezse atlanır. */
class StockfishTest {
    private val command = System.getenv("STOCKFISH")?.split(" ")
    private val engine by lazy { StockfishProcess(command!!) }

    @After
    fun close() {
        if (command != null) engine.close()
    }

    @Test
    fun wholeGame() {
        assumeTrue("STOCKFISH verilmedi", command != null)
        val game = Game(engine)
        fun talk(text: String): Reply {
            val r = game.handle(listOf(text))
            println("> $text\n  ${r.text}")
            return r
        }
        talk("Yeni oyun, seviye beş, beyaz benim")
        talk("Edirne dört")
        talk("Kim önde?")
        assertTrue(talk("En iyi beş hamle").text.startsWith("En iyi 5 hamle. 1: "))
        var r = talk("En iyi hamle ne?")
        assertTrue(r.text.startsWith("En iyi 3 hamle. 1: "))
        // Kötü oyuncu: her seferinde ilk kurallı hamleyi, uygulamanın söyleyeceği biçimde söyler.
        for (i in 0 until 60) {
            val before = r.position
            if (before.legalMoves.isEmpty()) break
            r = talk(Phrases.move(before.legalMoves[0], before))
            assertNotEquals(r.text, before, r.position)
        }
        assertTrue(r.text, r.position.legalMoves.isEmpty() && r.position.isCheck)
        r = talk("hatalarımı söyle")
        assertTrue(r.text, "hatalı hamle buldum" in r.text)
    }

    /** Android arka plandaki işlemi kapatırsa oyun kaldığı yerden sürer. */
    @Test
    fun restartsAfterBeingKilled() {
        assumeTrue("STOCKFISH verilmedi", command != null)
        engine.search(emptyList(), 0, 1, 50, 1)
        ProcessHandle.current().descendants().forEach { it.destroyForcibly() }
        Thread.sleep(200)
        val r = engine.search(listOf("e2e4"), 20, 5, 500, 2)
        assertTrue(Move.of(r.bestMove) in Position.START.after(Move.of("e2e4")!!).legalMoves)
        assertEquals(2, r.lines.size)
    }

    @Test
    fun missingFileIsReported() {
        try {
            StockfishProcess(listOf("/yok/stockfish")).start()
            fail()
        } catch (_: EngineException) {
        }
    }
}
