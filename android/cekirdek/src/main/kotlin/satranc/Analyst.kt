package satranc

/** Saklanan oyunu dinlerken söylenebilenler. */
enum class ReplayCommand {
    NEXT, PREVIOUS, REPEAT;

    companion object {
        val EXPECTED = listOf("sıradaki hamle", "sonraki hamle", "önceki hamle", "tekrar")
        private val words = listOf("sıradaki" to NEXT, "sonraki" to NEXT, "önceki" to PREVIOUS, "tekrar" to REPEAT)

        /** isSettled: kişi sustu. Susmadan "sıradaki" yetmez, yoksa uygulama "hamle" sözünün üstüne konuşur. */
        fun of(texts: List<String>, isSettled: Boolean): ReplayCommand? = texts.firstNotNullOfOrNull { text ->
            // Ses tanıma "sıra daki" diye ayırabilir; boşluklara bakılmaz.
            val said = Turkish.tokens(text).joinToString("")
            val (word, command) = words.filter { it.first in said }.maxByOrNull { said.lastIndexOf(it.first) }
                ?: return@firstNotNullOfOrNull null
            command.takeIf { isSettled || it == REPEAT || said.substringAfterLast(word).startsWith("hamle") }
        }
    }
}

/**
 * Saklanan oyunu Stockfish'le yorumlar: her hamlenin puanı, oyuncunun yanlışları ve daha iyisi.
 * Aynı anda tek iş parçacığından kullanılır.
 */
class Analyst(private val engine: ChessEngine, private val game: FinishedGame) {
    private val positions = Replay.positions(game) ?: listOf(Position.START)
    private val moves = game.moves.mapNotNull(Move::of)
    private val results = mutableMapOf<Int, EngineResult>()

    /** "3. hamle. Beyaz: Fil Bolu beş, +0,3. Bu bir hataydı. Daha iyisi: ... Siyah: ..." Yanıt gelmezse EngineException atar. */
    fun text(number: Int): String {
        val replay = Replay(game).apply { go(number) }
        return replay.text(replay.halves.associateWith(::note))
    }

    /** null: oyun o konumda bitmiştir. */
    private fun result(at: Int): EngineResult? = if (positions[at].legalMoves.isEmpty()) null
    else results.getOrPut(at) { engine.search(game.moves.take(at), 20, null, 400, 1) }

    private fun note(i: Int): String {
        val next = positions[i + 1]
        val after = result(i + 1)
        val score = after?.lines?.firstOrNull()?.let { ", ${Phrases.score(it, next.turn)}" }.orEmpty() + "."
        if (positions[i].turn != game.side) return score
        val before = result(i) ?: return score
        val best = Move.of(before.bestMove)?.takeIf { it != moves[i] && it in positions[i].legalMoves } ?: return score
        val left = if (after != null) 100 - after.winChance else if (next.isCheck) 100.0 else 50.0
        val verdict = Phrases.verdict(before.winChance - left) ?: return score
        return "$score Bu $verdict. Daha iyisi: ${Phrases.move(best, positions[i])}."
    }

    companion object {
        const val FAILURE = "Stockfish yanıt vermedi, puanı söyleyemiyorum."
    }
}
