package satranc

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

private class FakeEngine(results: List<EngineResult>) : ChessEngine {
    constructor(vararg moves: String) : this(moves.map { EngineResult(it) })

    private val left = ArrayDeque(results)
    override fun search(moves: List<String>, skill: Int, depth: Int?, milliseconds: Int, lines: Int): EngineResult =
        left.removeFirstOrNull() ?: throw EngineException("bitti")
}

class GameTest {
    private fun Game.says(text: String) = handle(listOf(text)).text

    @Test
    fun playsAndReplies() {
        val game = Game(FakeEngine("e7e5", "b8c6"))
        val first = game.handle(listOf("Edirne dört"))
        assertEquals("Piyon Edirne dört. Rakip: Piyon Edirne beş.", first.text)
        assertEquals(listOf("Açılış: Şah Piyonu Açılışı."), first.spokenDetails)
        assertEquals("At Fatsa üç. Rakip: At Ceyhan altı.", game.says("at Fatsa üç"))
        assertEquals("Rakip: At Ceyhan altı.", game.says("son hamle"))
        assertEquals("Ceyhan altı: siyah at.", game.says("Ceyhan altıda ne var"))
        val r = game.handle(listOf("geri al"))
        assertEquals("Hamleni geri aldım. Rakibin son hamlesi: Piyon Edirne beş. Sıra sende.", r.text)
        assertEquals(listOf("b1", "g1"), r.position.squares(Piece(Side.WHITE, Kind.KNIGHT)).map { it.name })
    }

    /** Emin olunmayan hamle sorulmadan oynanmaz. */
    @Test
    fun uncertainMoveIsConfirmed() {
        val game = Game(FakeEngine("e7e5"))
        var r = game.handle(listOf("fil Bolu beş", "Bolu dört"))
        assertEquals("Piyon Bolu dört, doğru mu?", r.text)
        assertTrue(r.isQuestion)
        assertEquals(Position.START, r.position)
        r = game.handle(listOf("hayır"))
        assertEquals(Position.START, r.position)
        game.says("fasta dört")
        assertEquals("Piyon Fatsa dört. Rakip: Piyon Edirne beş.", game.says("evet"))
    }

    @Test
    fun checkmateEndsGame() {
        val game = Game(FakeEngine("e7e5", "d8h4"))
        game.says("Piyon Fatsa üç")
        assertEquals(
            "Piyon Giresun dört. Rakip: Vezir Hatay dört, şah mat. Mat oldun, oyunu Stockfish kazandı.",
            game.says("Giresun dört"),
        )
        val r = game.handle(listOf("Edirne üç"))
        assertEquals(Side.WHITE, r.position.turn)
        assertTrue(r.text, r.text.startsWith("Mat oldun"))
    }

    @Test
    fun engineFailureLeavesBoardUntouched() {
        val r = Game(FakeEngine()).handle(listOf("Edirne dört"))
        assertEquals(Position.START, r.position)
        assertTrue(r.text, r.text.startsWith("Stockfish yanıt vermedi"))
    }

    @Test
    fun newGameAsksAndPlaysBlack() {
        val game = Game(FakeEngine("e7e5", "d2d4"))
        game.says("Edirne dört")
        assertTrue(game.handle(listOf("yeni oyun siyah benim seviye iki")).isQuestion)
        val r = game.handle(listOf("evet"))
        assertEquals(
            "Yeni oyun, seviye 2, siyah sensin. Rakip: Piyon Denizli dört.", r.text,
        )
        assertEquals(Side.BLACK, r.position.turn)
        assertEquals("Geri alınacak hamle yok.", game.says("geri al"))
    }

    /** Puan Lichess'teki gibi hep beyazın gözündendir. */
    @Test
    fun scoresFromWhitesSide() {
        for ((result, text) in listOf(
            EngineResult("e2e4", centipawns = 34) to "+0,3.", EngineResult("e2e4", centipawns = -215) to "−2,2.",
            EngineResult("e2e4", centipawns = 3) to "0,0.", EngineResult("e2e4", mate = 2) to "Beyaz 2 hamlede mat ediyor.",
        )) assertEquals(text, Game(FakeEngine(listOf(result))).says("kim önde"))
        val game = Game(
            FakeEngine(
                listOf(
                    EngineResult("e2e4"), EngineResult("e7e5", centipawns = 120), EngineResult("e7e5", mate = -3),
                ),
            ),
        )
        game.says("siyah benim, yeni oyun, seviye iki")
        assertEquals("−1,2.", game.says("kim önde"))
        assertEquals("Beyaz 3 hamlede mat ediyor.", game.says("kim önde"))
        assertEquals("eksi 1,2, artı 0,3", Phrases.spoken("−1,2, +0,3"))
    }

    @Test
    fun listsBestMoves() {
        val c = LineCollector()
        c.add(9, 1, Line("g1f3", 50))
        c.add(8, 2, Line("d2d4", 28))
        c.add(8, 1, Line("e2e4", 34))
        assertEquals(
            "En iyi 2 hamle. 1: Piyon Edirne dört, +0,3. 2: Piyon Denizli dört, +0,3.",
            Game(FakeEngine(listOf(EngineResult("e2e4", c.lines)))).says("en iyi iki hamle"),
        )
    }

    /** "At" duyulmadıysa piyon sessizce oynanmaz. */
    @Test
    fun missedKnightIsAsked() {
        val question = "Fatsa üç: at mı, piyon mu?"
        var game = Game(FakeEngine("e7e5"))
        val r = game.handle(listOf("Fatsa 3"))
        assertEquals(question, r.text)
        assertTrue(r.isQuestion)
        assertEquals(Position.START, r.position)
        assertEquals(question, game.says("tekrar söyle"))
        assertEquals(question, game.says("evet"))
        assertEquals("At Fatsa üç. Rakip: Piyon Edirne beş.", game.says("ad"))
        game = Game(FakeEngine("e7e5"))
        game.says("Fatsa 3")
        assertEquals("Piyon Fatsa üç. Rakip: Piyon Edirne beş.", game.says("piyon"))
        // Başka bir seçenekte "at" duyulmuş.
        game = Game(FakeEngine("e7e5"))
        assertEquals("At Fatsa üç, doğru mu?", game.handle(listOf("Fatsa 3", "at Fatsa 3")).text)
        assertEquals("At Fatsa üç. Rakip: Piyon Edirne beş.", game.says("evet"))
    }

    @Test
    fun confirmsMovesWhenChosen() {
        val game = Game(FakeEngine("e7e5"))
        game.preferences = Preferences(confirmsMoves = true)
        assertEquals("At Fatsa üç, doğru mu?", game.says("at Fatsa üç"))
        assertTrue(game.handle(listOf("tekrar söyle")).isQuestion)
        assertEquals(Position.START, game.handle(listOf("hayır")).position)
        game.says("Edirne dört")
        assertEquals("Piyon Edirne dört. Rakip: Piyon Edirne beş.", game.says("evet"))
    }

    @Test
    fun detailsFollowPreferences() {
        val after = EngineResult("g1f3", listOf(Line("g1f3", 30), Line("f1c4", 20), Line("d2d4", 10)))
        fun play(preferences: Preferences): Reply {
            val game = Game(FakeEngine(listOf(EngineResult("e7e5"), after)))
            game.preferences = preferences
            return game.handle(listOf("Edirne dört"))
        }
        val off = Preferences(opening = Delivery.OFF)
        val moves = "En iyi 3 hamle. 1: At Fatsa üç, +0,3. 2: Fil Ceyhan dört, +0,2. 3: Piyon Denizli dört, +0,1."
        var r = play(off.copy(score = Delivery.BOTH, bestMoves = Delivery.TEXT))
        assertEquals(listOf("Puan: +0,3.", moves), r.shownDetails)
        assertEquals(listOf("Puan: +0,3."), r.spokenDetails)
        r = play(off.copy(score = Delivery.VOICE, bestMoves = Delivery.VOICE))
        assertEquals(emptyList<String>(), r.shownDetails)
        assertEquals(listOf("Puan: +0,3.", moves), r.spokenDetails)
        r = play(off)
        assertEquals(emptyList<String>(), r.shownDetails + r.spokenDetails)
        // Puan gelmezse hamleler yine tahtada kalır.
        val game = Game(FakeEngine("e7e5"))
        game.preferences = Preferences(score = Delivery.BOTH)
        r = game.handle(listOf("Edirne dört"))
        assertEquals("Piyon Edirne dört. Rakip: Piyon Edirne beş.", r.text)
        assertEquals(listOf("Açılış: Şah Piyonu Açılışı."), r.spokenDetails)
    }

    /** Oyun sürerken sorulan soru süreyi dondurmaz. */
    @Test
    fun clockRunsDuringQuestion() {
        val t = 1000.0
        val game = Game(FakeEngine("e7e5", "b8c6"))
        val first = game.handle(listOf("yeni oyun beyaz benim seviye bir iki dakika artı 5 saniye"), t)
        assertEquals(GameChoice(SideChoice.WHITE, 1, TimeControl(2, 5)), first.started)
        game.handle(listOf("Edirne dört"), t)
        assertTrue(game.handle(listOf("Fatsa üç"), t).isQuestion)
        game.startClock(t + 10)
        assertEquals(100.0, game.clockTimes(t + 30)!!.first, 0.01)
    }

    @Test
    fun unclearAnswerKeepsQuestion() {
        val game = Game(FakeEngine("e7e5"))
        game.says("Edirne dört")
        game.says("oyunu bitir")
        val r = game.handle(listOf("ebet"))
        assertEquals("Oyunu bitireyim mi?", r.text)
        assertTrue(r.isQuestion)
        assertTrue(game.handle(listOf("ebet", "evet")).text.startsWith("Oyun bitti."))
    }

    /** Anlaşılmayan söz hamleden sonra konuşma başlatmaz ve tahtayı değiştirmez. */
    @Test
    fun unclearSpeechStaysQuiet() {
        val game = Game(FakeEngine("e7e5"))
        val played = game.handle(listOf("Edirne dört"))
        for (heard in listOf(emptyList(), listOf("hava çok güzel"))) {
            assertEquals(played.copy(isUnclear = true, spokenDetails = emptyList()), game.handle(heard))
        }
    }

    @Test
    fun endsGame() {
        val game = Game(FakeEngine("e7e5", "e7e5", "e7e5"))
        for (answer in listOf("evet", "eminim", "bitir")) {
            game.says("Edirne dört")
            assertEquals("Oyunu bitireyim mi?", game.says("oyunu yarıda bırakmak istiyorum"))
            assertTrue(answer, game.says(answer).startsWith("Oyun bitti."))
            assertEquals(Position.START, game.handle(listOf("yeni oyun beyaz benim seviye bir")).position)
        }
    }

    @Test
    fun asksSideAndLevel() {
        val game = Game(FakeEngine("e2e4", "d2d4"), level = 4)
        assertTrue(game.welcome().isQuestion)
        assertEquals("Kaçıncı seviye? Bir en kolay, sekiz en zor.", game.says("siyah"))
        assertEquals("Seviye birden sekize kadar olabilir. Kaçıncı seviye?", game.says("on"))
        var r = game.handle(listOf("altıncı seviye"))
        assertTrue(r.text, r.text.startsWith("Yeni oyun, seviye 6, siyah sensin. Rakip: Piyon Edirne dört."))
        assertEquals(6, r.level)
        game.says("yeni oyun on dakika artı beş")
        assertTrue(game.handle(listOf("evet")).isQuestion)
        assertEquals("Beyaz mı, siyah mı, rastgele mi?", game.says("yeni oyun on dakika"))
        game.says("aynı")
        r = game.handle(listOf("aynı"))
        assertTrue(r.text, r.text.startsWith("Yeni oyun, seviye 6, siyah sensin. Süre 10 dakika. Rakip: Piyon"))
    }

    @Test
    fun randomSideStarts() {
        val r = Game(FakeEngine("e2e4")).handle(listOf("yeni oyun rastgele seviye bir"))
        assertTrue(r.text, r.text.startsWith("Yeni oyun, seviye 1, "))
        assertEquals("beyaz sensin" in r.text, r.position == Position.START)
    }

    @Test
    fun analysisWalksAndBranches() {
        val game = Game(
            FakeEngine(
                listOf(EngineResult("e7e5"), EngineResult("b8c6")) + List(9) { EngineResult("e2e4", centipawns = 30) },
            ),
        )
        game.says("Edirne dört")
        val live = game.handle(listOf("at Fatsa üç"))
        assertEquals("İleri geri gitmek için önce analiz de.", game.says("geri"))
        var r = game.handle(listOf("analiz"))
        assertTrue(r.isAnalysis)
        assertTrue(r.text, r.text.endsWith("2. hamle, siyah: At Ceyhan altı. +0,3."))
        assertEquals("2. hamle, beyaz: At Fatsa üç. −0,3.", game.says("geri"))
        assertEquals("2. hamle, siyah: At Fatsa altı. +0,3.", game.says("at Fatsa altı"))
        assertEquals("Zaten sondasın.", game.says("ileri"))
        assertEquals("Başlangıç konumu. +0,3.", game.says("başa dön"))
        assertEquals("1. hamle, beyaz: Piyon Edirne dört. −0,3.", game.says("birinci hamleye git"))
        assertEquals("Açılış: Şah Piyonu Açılışı.", game.says("hangi açılış"))
        r = game.handle(listOf("oyuna dön"))
        assertEquals("Oyuna döndün. Sıra sende.", r.text)
        assertEquals(live.position, r.position)
        assertFalse(r.isAnalysis)
    }

    @Test
    fun clockRunsOnlyOnPlayersTurn() {
        val t = 1000.0
        val game = Game(FakeEngine("e7e5", "b8c6"))
        game.handle(listOf("yeni oyun beyaz benim seviye bir iki dakika artı 5 saniye"), t)
        game.startClock(t)
        assertEquals("ilk hamle beklenir", 120.0, game.clockTimes(t + 60)!!.first, 0.01)
        game.handle(listOf("Edirne dört"), t + 60)
        game.startClock(t + 70)
        assertEquals(100.0, game.clockTimes(t + 90)!!.first, 0.01)
        var r = game.handle(listOf("ne kadar sürem kaldı"), t + 90)
        assertTrue(r.text, r.text.startsWith("Senin 1 dakika 40 saniye"))
        game.startClock(t + 200)
        assertNull(game.tick(t + 220))
        assertEquals(ClockEvent.Warning("1 dakika kaldı."), game.tick(t + 245))
        assertNull(game.tick(t + 246))
        game.handle(listOf("at Fatsa üç"), t + 250)
        assertEquals(55.0, game.clockTimes(t + 999)!!.first, 0.01)
        game.startClock(t + 300)
        assertEquals("Süren bitti, oyunu Stockfish kazandı.", (game.tick(t + 356) as ClockEvent.Flag).reply.text)
        r = game.handle(listOf("Denizli dört"))
        assertTrue(r.text, r.text.startsWith("Süren bitti"))
    }

    @Test
    fun openingNames() {
        val positions = mutableListOf(Position.START)
        for (m in listOf("e2e4", "c7c5", "g1f3", "d7d6", "d2d4", "c5d4", "f3d4", "g8f6", "b1c3", "g7g6")) {
            positions += positions.last().after(Move.of(m)!!)
        }
        assertEquals(Opening("Sicilya Savunması", "Sicilya Savunması, Ejderha Varyantı"), Opening.find(positions))
        assertNull(Opening.find(listOf(Position.START)))
    }

    /** Uygulama kapansa da oyun kaldığı yerden sürer. */
    @Test
    fun savedGameContinues() {
        val game = Game(FakeEngine("e7e5", "b8c6"), 3)
        assertNull(game.saved())
        game.says("yeni oyun, seviye üç, beyaz benim, on dakika artı beş saniye")
        game.says("Edirne dört")
        val text = game.saved()!!.encoded()
        val again = Game(FakeEngine("b8c6"))
        val r = again.welcome(SavedGame.decode(text))
        assertEquals("Yarım kalan oyunun var: seviye 3, beyaz sensin, 2. hamledesin. Devam edelim mi?", r.text)
        assertTrue(r.isQuestion)
        assertEquals("Rakibin son hamlesi: Piyon Edirne beş. Sıra sende.", again.says("evet"))
        assertEquals("At Fatsa üç. Rakip: At Ceyhan altı.", again.says("at Fatsa üç"))
        assertTrue(again.clockTimes()!!.first in 590.0..610.0)
        // Soruya yanıt yerine hamle de söylenebilir.
        val third = Game(FakeEngine("b8c6"))
        third.welcome(SavedGame.decode(text))
        assertEquals("At Fatsa üç. Rakip: At Ceyhan altı.", third.says("at Fatsa üç"))
        val fourth = Game(FakeEngine())
        fourth.welcome(SavedGame.decode(text))
        val no = fourth.handle(listOf("hayır"))
        assertEquals("Beyaz mı, siyah mı, rastgele mi?", no.text)
        assertEquals(Position.START, no.position)
    }

    @Test
    fun brokenSaveIsIgnored() {
        for (text in listOf("", "2|white|3|0|0|0|0|e2e4 e7e5", "1|white|9|0|0|0|0|e2e4 e7e5", "1|white|x|0|0|0|0|e2e4")) {
            assertNull(text, SavedGame.decode(text))
        }
        for (moves in listOf("e2e5 e7e5", "e2e4", "f2f3 e7e5 g2g4 d8h4", "")) {
            val r = Game(FakeEngine()).welcome(SavedGame.decode("1|white|3|0|0|0.0|0.0|$moves"))
            assertTrue(r.text, r.text.startsWith("Sesli satranç, rakibin Stockfish. Beyaz mı"))
            assertEquals(Position.START, r.position)
        }
    }

    /** Abonelik yoksa yeni oyun başlamaz, ama başlamış oyun bitene kadar oynanır. */
    @Test
    fun newGameNeedsSubscription() {
        val game = Game(FakeEngine("e7e5", "b8c6"))
        game.canStart = false
        assertTrue(game.welcome().needsSubscription)
        assertTrue(game.handle(listOf("yeni oyun, seviye üç, beyaz benim")).needsSubscription)
        val r = game.handle(listOf("Edirne dört"))
        assertTrue(r.needsSubscription)
        assertEquals(Position.START, r.position)
        assertFalse(game.handle(listOf("yardım")).needsSubscription)
        game.canStart = true
        assertFalse(game.welcome().needsSubscription)
        game.says("beyaz")
        game.says("bir")
        game.says("Edirne dört")
        game.canStart = false
        assertEquals("At Fatsa üç. Rakip: At Ceyhan altı.", game.says("at Fatsa üç"))
        val again = game.handle(listOf("yeni oyun"))
        assertTrue(again.needsSubscription)
        assertEquals("oyun yerinde durur", 5, again.position.fullmove + 2)
        assertEquals("Rakip: At Ceyhan altı.", game.says("son hamle"))
    }

    /** Biten oyun bir kez bildirilir; geri alınıp yeniden bitirilirse yeniden. */
    @Test
    fun finishedGameIsReportedOnce() {
        val game = Game(FakeEngine("e7e5", "d8h4", "d8h4"))
        assertNull(game.handle(listOf("Piyon Fatsa üç")).finished)
        val end = game.handle(listOf("Giresun dört")).finished!!
        assertEquals(listOf("f2f3", "e7e5", "g2g4", "d8h4"), end.moves)
        assertEquals("Mat oldun, oyunu Stockfish kazandı.", end.result)
        assertNull(game.handle(listOf("tekrar söyle")).finished)
        assertNull(game.handle(listOf("Edirne üç")).finished)
        assertNull(game.handle(listOf("geri al")).finished)
        assertEquals(end, game.handle(listOf("Giresun dört")).finished)
        val left = Game(FakeEngine("e7e5"))
        left.says("Edirne dört")
        assertNull(left.handle(listOf("oyunu bitir")).finished)
        assertEquals("Oyunu bıraktın.", left.handle(listOf("evet")).finished!!.result)
    }

    @Test
    fun archiveNumbersReplacesAndDeletes() {
        val file = java.io.File.createTempFile("oyunlar", null).also { it.delete() }
        fun game(id: String, result: String = "Mat ettin, tebrikler!") =
            FinishedGame(Side.BLACK, 3, listOf("e2e4", "e7e5"), result, id)
        val archive = GameArchive(file)
        assertEquals(listOf(1, 2, 3), listOf("a", "b", "c").map { archive.save(game(it)) })
        assertEquals("aynı oyun yerinde yenilenir", 2, archive.save(game("b", "Oyunu bıraktın.")))
        archive.delete("a")
        assertEquals(listOf("b", "c"), GameArchive(file).games.map { it.id })
        assertEquals(3, archive.save(game("d")))
        file.appendText("bozuk\n1|x|white|3|Pat|e2e5\n1|y|white|3|Pat|\n")
        assertEquals(listOf(game("b", "Oyunu bıraktın."), game("c"), game("d")), GameArchive(file).games)
        file.delete()
    }

    @Test
    fun replayCommands() {
        fun of(text: String, isSettled: Boolean = false) = ReplayCommand.of(listOf(text), isSettled)
        assertEquals(ReplayCommand.NEXT, of("Sıradaki hamle"))
        assertEquals(ReplayCommand.NEXT, of("tamam şimdi sıra daki hamleyi söyle"))
        assertEquals(ReplayCommand.NEXT, ReplayCommand.of(listOf("sıradaki", "sıradaki hamle"), false))
        assertNull("söz bitmeden konuşulmaz", of("sıradaki"))
        assertEquals(ReplayCommand.NEXT, of("sıradaki", true))
        assertEquals(ReplayCommand.PREVIOUS, of("bir önceki hamle"))
        assertEquals(ReplayCommand.REPEAT, of("tekrar"))
        assertNull(of("piyonu Edirne dörde koydum", true))
        assertNull(ReplayCommand.of(emptyList(), true))
        // Uygulamanın kendi sözleri ve düğme adları komut sayılmaz.
        for (own in listOf("1. hamle. Beyaz: Piyon Edirne dört, +0,3.", "Sesle ilerle", "Durdur", "Geri", "Oyun 2 analizi")) {
            assertNull(own, of(own, true))
        }
    }

    /** Her yarım hamlede puan, yalnız oyuncunun yanlışında yorum; her konum bir kez aranır. */
    @Test
    fun analystNamesMistakes() {
        val analyst = Analyst(
            FakeEngine(
                listOf(
                    EngineResult("e7e5", -200),
                    EngineResult("e2e4", 300),
                    EngineResult("b1c3", 30),
                    EngineResult("d8h4", mate = 1),
                ),
            ),
            FinishedGame(Side.WHITE, 2, listOf("f2f3", "e7e5", "g2g4", "d8h4"), "Mat oldun."),
        )
        assertEquals(
            "1. hamle. Beyaz: Piyon Fatsa üç, +2,0. Bu zayıf bir hamleydi. Daha iyisi: Piyon Edirne dört. " +
                "Siyah: Piyon Edirne beş, +0,3.",
            analyst.text(1),
        )
        repeat(2) {
            assertEquals(
                "2. hamle. Beyaz: Piyon Giresun dört, siyah 1 hamlede mat ediyor. Bu ciddi bir hataydı. " +
                    "Daha iyisi: At Ceyhan üç. Siyah: Vezir Hatay dört, şah mat. Mat oldun.",
                analyst.text(2),
            )
        }
    }

    /** Bir hamlede beyazın ve siyahın hamlesi birlikte okunur. */
    @Test
    fun replayStepsThroughMoves() {
        val mate = Replay(FinishedGame(Side.WHITE, 2, listOf("f2f3", "e7e5", "g2g4", "d8h4"), "Mat oldun, oyunu Stockfish kazandı."))
        mate.go(-1)
        assertEquals("Başlangıç. Beyaz sendin, seviye 2.", mate.text)
        assertNull(mate.lastMove)
        mate.go(1)
        assertEquals("1. hamle. Beyaz: Piyon Fatsa üç. Siyah: Piyon Edirne beş.", mate.text)
        mate.go(99)
        assertEquals(2, mate.number)
        assertTrue(mate.isAtEnd)
        assertEquals(
            "2. hamle. Beyaz: Piyon Giresun dört. Siyah: Vezir Hatay dört, şah mat. Mat oldun, oyunu Stockfish kazandı.",
            mate.text,
        )
        // Beyazın son hamlesiyle biten oyun
        val odd = Replay(FinishedGame(Side.BLACK, 1, listOf("e2e4", "e7e5", "g1f3"), "Oyunu bıraktın."))
        odd.go(2)
        assertEquals("2. hamle. Beyaz: At Fatsa üç. Oyunu bıraktın.", odd.text)
        assertEquals("g1f3", odd.lastMove?.uci)
        assertTrue(odd.isAtEnd)
    }
}
