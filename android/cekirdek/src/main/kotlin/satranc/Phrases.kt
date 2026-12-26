// Tahtayı ve hamleleri Türkçe cümleye çevirir.
package satranc

object Phrases {
    private val numbers = listOf("bir", "iki", "üç", "dört", "beş", "altı", "yedi", "sekiz")
    private val fromNumbers =
        listOf("birden", "ikiden", "üçten", "dörtten", "beşten", "altıdan", "yediden", "sekizden")

    fun name(kind: Kind): String = when (kind) {
        Kind.KING -> "şah"
        Kind.QUEEN -> "vezir"
        Kind.ROOK -> "kale"
        Kind.BISHOP -> "fil"
        Kind.KNIGHT -> "at"
        Kind.PAWN -> "piyon"
    }

    fun name(side: Side): String = if (side == Side.WHITE) "beyaz" else "siyah"

    private fun file(index: Int) = capitalized(Turkish.fileWords[index][0])

    /** "Fatsa üç" */
    fun square(s: Square): String = "${file(s.file)} ${numbers[s.rank]}"

    private fun from(s: Square) = "${file(s.file)} ${fromNumbers[s.rank]}"

    fun capitalized(text: String): String {
        val first = text.firstOrNull() ?: return text
        return (if (first == 'i') 'İ' else first.uppercaseChar()) + text.substring(1)
    }

    /** "At Fatsa üç", "At alır Edirne beş, şah" */
    fun move(m: Move, p: Position): String {
        val text = StringBuilder()
        if (p.isCastling(m)) {
            text.append(if (m.to.file == 6) "Kısa rok" else "Uzun rok")
        } else {
            val kind = p[m.from]?.kind ?: Kind.PAWN
            val hasRival = p.legalMoves.any { it.to == m.to && it.from != m.from && p[it.from]?.kind == kind }
            text.append(capitalized(name(kind)))
            val takes = p.captured(m) != null
            if (hasRival || (kind == Kind.PAWN && takes)) text.append(" ").append(from(m.from))
            if (takes) text.append(" alır")
            text.append(" ").append(square(m.to))
            m.promotion?.let { text.append(", ").append(name(it)).append(" oldu") }
        }
        val next = p.after(m)
        if (next.isCheck) text.append(if (next.legalMoves.isEmpty()) ", şah mat" else ", şah")
        return text.toString()
    }

    /** "Beyaz: şah Giresun bir. vezir Denizli bir. ..." */
    fun pieces(side: Side, p: Position, only: Kind? = null): String {
        val order = listOf(Kind.KING, Kind.QUEEN, Kind.ROOK, Kind.BISHOP, Kind.KNIGHT, Kind.PAWN)
        val parts = order.filter { only == null || it == only }.mapNotNull { kind ->
            val squares = p.squares(Piece(side, kind))
            if (squares.isEmpty()) null else "${name(kind)} ${squares.joinToString(", ", transform = ::square)}"
        }
        if (parts.isEmpty()) return "${capitalized(name(side))}: yok."
        return "${capitalized(name(side))}: ${parts.joinToString(". ")}."
    }

    /** "4 dakika 12 saniye" */
    fun time(seconds: Double): String {
        val total = seconds.toInt()
        val parts = listOf(total / 60 to "dakika", total % 60 to "saniye").filter { it.first > 0 }
        return if (parts.isEmpty()) "0 saniye" else parts.joinToString(" ") { "${it.first} ${it.second}" }
    }

    /** 124 → "+1,2" */
    fun score(centipawns: Int): String {
        val tenths = (kotlin.math.abs(centipawns) + 5) / 10
        val sign = if (tenths == 0) "" else if (centipawns > 0) "+" else "−"
        return "$sign${tenths / 10},${tenths % 10}"
    }

    /** Lichess'teki gibi hep beyazın gözünden: "+1,2" beyaz, "−1,2" siyah önde. turn: puanlanan konumda sırası gelen. */
    fun score(line: Line, turn: Side): String {
        val sign = if (turn == Side.WHITE) 1 else -1
        val mate = line.mate ?: return score((line.centipawns ?: 0) * sign)
        return "${name(if (mate * sign > 0) Side.WHITE else Side.BLACK)} ${kotlin.math.abs(mate)} hamlede mat ediyor"
    }

    /** drop: hamlenin düşürdüğü kazanma olasılığı. Eşit konumda 5 yaklaşık yarım, 10 bir, 15 bir buçuk piyondur. */
    fun verdict(drop: Double): String? = when {
        drop >= 15 -> "ciddi bir hataydı"
        drop >= 10 -> "bir hataydı"
        drop >= 5 -> "zayıf bir hamleydi"
        else -> null
    }

    /** Ekrandaki metnin seslendirilecek biçimi: "+1,2" → "artı 1,2" */
    fun spoken(text: String): String = text.replace("+", "artı ").replace("−", "eksi ")
}
