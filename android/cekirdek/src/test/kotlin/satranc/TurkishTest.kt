package satranc

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import kotlin.random.Random

class TurkishTest {
    private fun uci(text: String, fen: String? = null): String =
        when (val r = Turkish.move(text, fen?.let { Position.of(it)!! } ?: Position.START)) {
            is MoveResult.Legal -> r.move.uci + if (r.uncertain) "?" else ""
            is MoveResult.Ambiguous -> "ambiguous:" + r.moves.map { it.uci }.sorted().joinToString(",")
            is MoveResult.Illegal -> "illegal"
            MoveResult.NotAMove -> "none"
        }

    @Test
    fun plainMoves() {
        for ((text, expected) in listOf(
            "Edirne dört" to "e2e4", "edirne 4" to "e2e4", "Edirne 4." to "e2e4", "E4" to "e2e4",
            "e 4" to "e2e4", "EDİRNE DÖRT" to "e2e4", "Edirne dörde" to "e2e4",
            "Edirne 4'e" to "e2e4", "Edirne ikiden Edirne dörde" to "e2e4",
            "Edirne 2'den Edirne 4'e oyna" to "e2e4", "Edirne iki dört" to "e2e4", "e2e4" to "e2e4",
            "e2 e4" to "e2e4", "At Fatsa üç" to "g1f3", "at f3" to "g1f3", "atı Fatsa 3'e" to "g1f3",
            "at Fatsa'ya" to "none", "Piyon Denizli dört" to "d2d4", "de dört" to "d2d4",
            "ge üç" to "g2g3", "Giresun birdeki at Fatsa üç" to "g1f3", "Hatay altı" to "illegal",
            "fasta 3" to "ambiguous:f2f3,g1f3", "Fil Bolu beş" to "illegal", "at alır Fatsa üç" to "illegal",
            "Cide 4" to "c2c4", "Çanakkale dört" to "c2c4", "Ankara dört" to "a2a4",
            "Fatsa üç at" to "ambiguous:f2f3,g1f3", "Fatsa üç" to "ambiguous:f2f3,g1f3",
            "piyon Fatsa üç" to "f2f3", "ad Fatsa 3" to "g1f3?", "hat f3" to "g1f3?", "atfatsa 3" to "g1f3?",
            "atf3" to "g1f3?", "ad Edirne 4" to "e2e4", "Hatay dört" to "h2h4", "merhaba nasılsın" to "none",
            // Harfleri ayrı işaretle yazılmış (NFD) metin
            "Edirne do\u0308rt" to "e2e4",
        )) assertEquals(text, expected, uci(text))
    }

    @Test
    fun castlingCapturesPromotion() {
        val castle = "r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1"
        assertEquals("e1g1", uci("kısa rok", castle))
        assertEquals("e1c1", uci("Uzun rok yap", castle))
        assertEquals("ambiguous:e1c1,e1g1", uci("rok", castle))
        assertEquals("illegal", uci("kısa rok"))
        val capture = "4k3/8/8/3p4/4P1P1/8/8/4K3 w - - 0 1"
        assertEquals("e4d5", uci("Edirne alır Denizli beş", capture))
        assertEquals("e4d5", uci("Denizli beş", capture))
        val seventh = "4k3/3p4/2P5/8/8/8/8/4K3 w - - 0 1"
        assertEquals("illegal", uci("piyon yedi Denizli beşi", seventh))
        assertEquals("c6d7", uci("piyon Denizli yediyi alır", seventh))
        val promote = "8/P6k/8/8/8/8/8/K7 w - - 0 1"
        assertEquals("a7a8q", uci("Ankara sekiz", promote))
        assertEquals("a7a8q", uci("Ankara sekiz vezir", promote))
        assertEquals("a7a8n", uci("Ankara sekiz at", promote))
        assertEquals("a7a8r", uci("Ankara yediden Ankara sekize kale", promote))
    }

    @Test
    fun ambiguityAndGuess() {
        val knights = "4k3/8/8/8/8/5N2/8/1N2K3 w - - 0 1"
        assertEquals("ambiguous:b1d2,f3d2", uci("at Denizli iki", knights))
        assertEquals("b1d2", uci("Bolu at Denizli iki", knights))
        assertEquals("f3d2", uci("Fatsa üçteki at Denizli iki", knights))
        val options = listOf(Move.of("b1d2")!!, Move.of("f3d2")!!)
        val p = Position.of(knights)!!
        assertEquals(listOf(options[0]), Turkish.narrow(options, "Bolu birdeki", p))
        assertEquals(listOf(options[1]), Turkish.narrow(options, "Fatsa", p))
        // Taş söylenmedi, piyon gidemiyor: tek seçenek varsa bile sorulur.
        assertEquals("h4f5?", uci("Fatsa beş", "4k3/8/8/8/7N/8/8/4K3 w - - 0 1"))
    }

    /** Uygulamanın kendi söylediği her hamleyi geri anlaması gerekir. */
    @Test
    fun everySpokenMoveIsUnderstood() {
        val random = Random(7)
        var checked = 0
        repeat(25) {
            var p = Position.START
            for (ply in 0 until 80) {
                val legal = p.legalMoves
                if (legal.isEmpty()) break
                for (m in legal) {
                    if (ply % 4 != 0 && m.promotion == null) continue
                    val spoken = Phrases.move(m, p)
                    assertEquals(spoken, MoveResult.Legal(m, false), Turkish.move(spoken, p))
                    assertNull(spoken, Turkish.command(spoken))
                    checked++
                }
                p = p.after(legal.random(random))
            }
        }
        assertTrue("$checked", checked > 5_000)
    }

    @Test
    fun microphoneClosesSoonAfterMove() {
        fun pause(text: String, answer: Boolean = false) =
            Turkish.pauseBeforeClosing(text, Position.START, answer)
        assertEquals(0.5, pause("At Fatsa üç"), 0.0)
        assertEquals(0.5, pause("evet"), 0.0)
        assertEquals(1.2, pause("en iyi"), 0.0)
        assertEquals(2.0, pause("At Fatsa"), 0.0)
        assertEquals(2.0, pause("dört"), 0.0)
        assertEquals(0.7, pause("Fatsa üç"), 0.0)
        assertEquals(0.7, pause("piyon", answer = true), 0.0)
        val expected = Turkish.expectedPhrases(Position.START)
        assertTrue("at Fatsa üç" in expected && expected.size < 100)
        assertEquals(0.7, pause("dört", answer = true), 0.0)
    }

    @Test
    fun commands() {
        fun timed(minutes: Int, increment: Int = 0) = ClockChoice.Timed(TimeControl(minutes, increment))
        for ((text, expected) in listOf(
            "yeni oyun" to Command.NewGame(),
            "Yeni oyun, seviye beş, siyah benim" to Command.NewGame(5, SideChoice.BLACK),
            "Seviye 3 beyaz benim" to Command.NewGame(3, SideChoice.WHITE),
            "yeni oyun rastgele" to Command.NewGame(side = SideChoice.RANDOM),
            "siyah" to Command.ChooseSide(SideChoice.BLACK),
            "rastgele olsun" to Command.ChooseSide(SideChoice.RANDOM),
            "yeni oyun on dakika" to Command.NewGame(clock = timed(10)),
            "yeni oyun seviye üç on beş dakika artı on saniye siyah benim" to
                Command.NewGame(3, SideChoice.BLACK, timed(15, 10)),
            "5+3 oynayalım" to Command.NewGame(clock = timed(5, 3)),
            "10 dakikalık oyun" to Command.NewGame(clock = timed(10)),
            "yeni oyun, seviye 3, siyah, süresiz" to Command.NewGame(3, SideChoice.BLACK, ClockChoice.Untimed),
            "yeni oyun, seviye 3, rastgele, 3 dakika artı 0 saniye" to
                Command.NewGame(3, SideChoice.RANDOM, timed(3)),
            "süresiz oyun" to Command.NewGame(clock = ClockChoice.Untimed),
            "kaç dakikam kaldı" to Command.Plain.CLOCK, "ne kadar sürem kaldı" to Command.Plain.CLOCK,
            "saat" to Command.Plain.CLOCK, "hangi açılış bu" to Command.Plain.OPENING,
            "analiz" to Command.Plain.ANALYSIS, "analiz tahtasını aç" to Command.Plain.ANALYSIS,
            "oyuna dön" to Command.Plain.LEAVE_ANALYSIS, "analizden çık" to Command.Plain.LEAVE_ANALYSIS,
            "ileri" to Command.Step(1), "üç hamle geri" to Command.Step(-3), "bir önceki hamle" to Command.Step(-1),
            "başa dön" to Command.Plain.GO_TO_START, "sona git" to Command.Plain.GO_TO_END,
            "on ikinci hamleye git" to Command.GoToMove(12), "12. hamleye git" to Command.GoToMove(12),
            "aynı kalsın" to Command.Plain.SAME,
            "seviye yedi" to Command.SetLevel(7), "üçüncü seviye" to Command.SetLevel(3),
            "En iyi hamle ne?" to Command.BestMoves(3), "en iyi 5 hamle" to Command.BestMoves(5),
            "en iyi üç hamleyi söyle" to Command.BestMoves(3), "en iyi tek hamle" to Command.BestMoves(1),
            "oyunu bitir" to Command.Plain.RESIGN, "oyunu yarıda bırakmak istiyorum" to Command.Plain.RESIGN,
            "oyundan çık" to Command.Plain.RESIGN, "eminim" to Command.Plain.YES, "Kim önde" to Command.Plain.EVALUATE,
            "Bolu dörtte ne var" to Command.SquareInfo(Square.of("b4")!!),
            "b4'te ne var" to Command.SquareInfo(Square.of("b4")!!),
            "atlarım nerede" to Command.WhereIs(Kind.KNIGHT, true),
            "rakibin veziri nerede" to Command.WhereIs(Kind.QUEEN, false),
            "kaleler nerede" to Command.WhereIs(Kind.ROOK, null),
            "taşlarım nerede" to Command.WhereIs(null, true),
            "tahtayı oku" to Command.Plain.READ_BOARD, "son hamle neydi" to Command.Plain.LAST_MOVE,
            "son beş hamle" to Command.Plain.HISTORY, "geri al" to Command.Plain.TAKE_BACK,
            "hatalarımı söyle" to Command.Plain.REVIEW, "tekrar et" to Command.Plain.REPEAT_LAST,
            "son sözü bir daha söyle" to Command.Plain.REPEAT_LAST, "kaçırdım" to Command.Plain.REPEAT_LAST,
            "rakip ne oynadı" to Command.Plain.LAST_MOVE, "beyaz taşlar" to Command.Pieces(Side.WHITE, null),
            "siyah taşları oku" to Command.Pieces(Side.BLACK, null),
            "siyah atlar nerede" to Command.Pieces(Side.BLACK, Kind.KNIGHT),
            "taşları oku" to Command.WhereIs(null, null),
            "sıra kimde" to Command.Plain.WHOSE_TURN, "yardım" to Command.Plain.HELP,
            "terk ediyorum" to Command.Plain.RESIGN, "evet" to Command.Plain.YES, "hayır" to Command.Plain.NO,
            "Edirne dört" to null, "kısa rok" to null,
        )) assertEquals(text, expected, Turkish.command(text))
    }
}
