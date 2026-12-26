package satranc

import java.io.File

/** Biten ve saklanan oyun. id: aynı oyun geri alınıp yeniden bitirilirse eskisinin yerine geçsin diye. */
data class FinishedGame(val side: Side, val level: Int, val moves: List<String>, val result: String, val id: String = "") {
    /** "1|kimlik|white|3|Mat ettin, tebrikler!|e2e4 e7e5"; bir satır. */
    fun encoded(): String = listOf(
        "1", id, if (side == Side.WHITE) "white" else "black", level, result.replace(Regex("[|\r\n]"), " "), moves.joinToString(" "),
    ).joinToString("|")

    companion object {
        /** Bozuk ya da oynanamayan kayıtta null. */
        fun decode(line: String): FinishedGame? {
            val f = line.split("|")
            if (f.size != 6 || f[0] != "1" || f[2] !in listOf("white", "black")) return null
            val game = FinishedGame(
                if (f[2] == "white") Side.WHITE else Side.BLACK, f[3].toIntOrNull() ?: return null,
                f[5].split(" ").filter { it.isNotEmpty() }, f[4], f[1],
            )
            return game.takeIf { Replay.positions(it) != null }
        }
    }
}

/** Oyunlarım: eskiden yeniye. Listedeki yeri oyunun numarasıdır; biri silinince sonrakiler bir öne geçer. */
class GameArchive(private val file: File) {
    var games: List<FinishedGame> = if (file.exists()) file.readLines().mapNotNull(FinishedGame::decode) else emptyList()
        private set

    /** Kimliği aynı olan varsa onun yerine, yoksa sona koyar. Oyunun numarasını döndürür. */
    @Synchronized
    fun save(game: FinishedGame): Int {
        val at = games.indexOfFirst { it.id == game.id }
        write(if (at < 0) games + game else games.toMutableList().also { it[at] = game })
        return if (at < 0) games.size else at + 1
    }

    @Synchronized
    fun delete(id: String) = write(games.filter { it.id != id })

    /** Yarıda kesilirse eski liste bozulmasın diye önce yanına yazılır. */
    private fun write(new: List<FinishedGame>) {
        val draft = File(file.path + ".yeni")
        draft.writeText(new.joinToString("") { it.encoded() + "\n" })
        if (!draft.renameTo(file)) throw java.io.IOException("Oyunlar saklanamadı")
        games = new
    }
}

/** Saklanan oyunu hamle hamle gezer; bir hamle, beyazın ve siyahın o sıradaki hamlesidir. */
class Replay(private val game: FinishedGame) {
    private val positions = positions(game) ?: listOf(Position.START)
    private val moves = game.moves.mapNotNull(Move::of)

    /** Kaçıncı hamledeyiz; 0: başlangıç. */
    var number = 0
        private set
    val count get() = positions.size / 2
    val isAtEnd get() = number == count
    private val index get() = minOf(number * 2, positions.lastIndex)
    val position get() = positions[index]
    val lastMove get() = if (index == 0) null else moves[index - 1]

    fun go(to: Int) {
        number = to.coerceIn(0, count)
    }

    /** Bu hamledeki yarım hamleler. */
    internal val halves get() = maxOf(0, number * 2 - 2) until index

    /** "3. hamle. Beyaz: Fil Bolu beş. Siyah: Piyon Ankara altı." Sonda oyunun nasıl bittiği de söylenir. */
    val text get() = text(emptyMap())

    /** notes: yarım hamlenin arkasına, nokta yerine eklenecek söz. */
    internal fun text(notes: Map<Int, String>): String {
        if (number == 0) return "Başlangıç. ${Phrases.capitalized(Phrases.name(game.side))} sendin, seviye ${game.level}."
        val both = halves.joinToString(" ") { i ->
            "${Phrases.capitalized(Phrases.name(positions[i].turn))}: ${Phrases.move(moves[i], positions[i])}${notes[i] ?: "."}"
        }
        return "$number. hamle. $both" + if (isAtEnd) " ${game.result}" else ""
    }

    companion object {
        /** null: hamlelerden biri kurala uymuyor ya da hiç hamle yok. */
        internal fun positions(game: FinishedGame): List<Position>? {
            val all = mutableListOf(Position.START)
            for (uci in game.moves) {
                val move = Move.of(uci)?.takeIf { it in all.last().legalMoves } ?: return null
                all += all.last().after(move)
            }
            return all.takeIf { it.size > 1 }
        }
    }
}
