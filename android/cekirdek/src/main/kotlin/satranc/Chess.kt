// Satranç kuralları: tahta, yasal hamleler, mat ve beraberlik.
package satranc

enum class Side {
    WHITE, BLACK;

    val other: Side get() = if (this == WHITE) BLACK else WHITE
}

enum class Kind(val letter: Char) {
    PAWN('p'), KNIGHT('n'), BISHOP('b'), ROOK('r'), QUEEN('q'), KING('k');

    companion object {
        fun of(letter: Char): Kind? = entries.find { it.letter == letter }
    }
}

data class Piece(val side: Side, val kind: Kind) {
    val letter: Char get() = if (side == Side.WHITE) kind.letter.uppercaseChar() else kind.letter
}

/** 0 = a1, 7 = h1, 63 = h8. */
data class Square(val index: Int) {
    constructor(file: Int, rank: Int) : this(rank * 8 + file)

    val file: Int get() = index and 7
    val rank: Int get() = index shr 3
    val name: String get() = "${'a' + file}${rank + 1}"

    fun offset(df: Int, dr: Int): Square? {
        val f = file + df
        val r = rank + dr
        return if (f in 0..7 && r in 0..7) Square(f, r) else null
    }

    companion object {
        fun of(name: String): Square? =
            if (name.length == 2 && name[0] in 'a'..'h' && name[1] in '1'..'8') Square(name[0] - 'a', name[1] - '1')
            else null
    }
}

data class Move(val from: Square, val to: Square, val promotion: Kind? = null) {
    val uci: String get() = from.name + to.name + (promotion?.letter ?: "")

    companion object {
        /** "e2e4", "e7e8q" */
        fun of(uci: String): Move? {
            if (uci.length !in 4..5) return null
            val from = Square.of(uci.substring(0, 2)) ?: return null
            val to = Square.of(uci.substring(2, 4)) ?: return null
            return Move(from, to, uci.getOrNull(4)?.let(Kind::of))
        }
    }
}

/** Değişmez: her hamle yeni bir konum üretir. */
class Position private constructor(
    private val board: Array<Piece?>,
    val turn: Side,
    /** K, Q, k, q */
    private val castling: BooleanArray,
    private val enPassant: Square?,
    val halfmoves: Int,
    val fullmove: Int,
) {
    operator fun get(square: Square): Piece? = board[square.index]

    fun squares(piece: Piece): List<Square> = board.indices.filter { board[it] == piece }.map { Square(it) }

    override fun equals(other: Any?): Boolean =
        other is Position && board.contentEquals(other.board) && turn == other.turn &&
            castling.contentEquals(other.castling) && enPassant == other.enPassant &&
            halfmoves == other.halfmoves && fullmove == other.fullmove

    override fun hashCode(): Int = board.contentHashCode() * 31 + turn.ordinal

    /** "rnbq.../... w KQkq": FEN'in ilk üç alanı. */
    val placementKey: String
        get() {
            val rows = (7 downTo 0).joinToString("/") { rank ->
                val row = StringBuilder()
                var empty = 0
                for (file in 0..7) {
                    val p = board[rank * 8 + file]
                    if (p == null) {
                        empty++
                    } else {
                        if (empty > 0) row.append(empty)
                        empty = 0
                        row.append(p.letter)
                    }
                }
                if (empty > 0) row.append(empty)
                row
            }
            val rights = "KQkq".filterIndexed { i, _ -> castling[i] }
            return "$rows ${if (turn == Side.WHITE) "w" else "b"} ${rights.ifEmpty { "-" }}"
        }

    /** Tekrar sayımı için: taşlar, sıra, rok hakları ve oynanabilir geçerken alma. */
    val repetitionKey: String
        get() = placementKey + " " + (if (legalMoves.any(::isEnPassant)) enPassant!!.name else "-")

    // Saldırılar

    fun isAttacked(sq: Square, by: Side): Boolean {
        val back = if (by == Side.WHITE) -1 else 1
        for (df in intArrayOf(-1, 1)) {
            if (sq.offset(df, back)?.let(::get) == Piece(by, Kind.PAWN)) return true
        }
        for ((df, dr) in KNIGHT_STEPS) {
            if (sq.offset(df, dr)?.let(::get) == Piece(by, Kind.KNIGHT)) return true
        }
        for ((dirs, kind) in listOf(STRAIGHT to Kind.ROOK, DIAGONAL to Kind.BISHOP)) {
            for ((df, dr) in dirs) {
                var step = 1
                while (true) {
                    val s = sq.offset(df * step, dr * step) ?: break
                    val p = this[s]
                    if (p != null) {
                        if (p.side == by && (p.kind == kind || p.kind == Kind.QUEEN || (p.kind == Kind.KING && step == 1))) {
                            return true
                        }
                        break
                    }
                    step++
                }
            }
        }
        return false
    }

    fun isInCheck(side: Side): Boolean {
        val king = squares(Piece(side, Kind.KING)).firstOrNull() ?: return false
        return isAttacked(king, side.other)
    }

    val isCheck: Boolean get() = isInCheck(turn)

    // Hamleler

    val legalMoves: List<Move> by lazy { pseudoMoves().filter { !after(it).isInCheck(turn) } }

    private fun pseudoMoves(): List<Move> {
        val moves = mutableListOf<Move>()
        for (i in 0..63) {
            val p = board[i] ?: continue
            if (p.side != turn) continue
            val from = Square(i)
            when (p.kind) {
                Kind.PAWN -> addPawnMoves(from, moves)
                Kind.KNIGHT -> addSteps(from, KNIGHT_STEPS, false, moves)
                Kind.BISHOP -> addSteps(from, DIAGONAL, true, moves)
                Kind.ROOK -> addSteps(from, STRAIGHT, true, moves)
                Kind.QUEEN -> addSteps(from, STRAIGHT + DIAGONAL, true, moves)
                Kind.KING -> {
                    addSteps(from, STRAIGHT + DIAGONAL, false, moves)
                    addCastling(from, moves)
                }
            }
        }
        return moves
    }

    private fun addSteps(from: Square, dirs: List<Pair<Int, Int>>, slides: Boolean, moves: MutableList<Move>) {
        for ((df, dr) in dirs) {
            var step = 1
            while (true) {
                val s = from.offset(df * step, dr * step) ?: break
                val p = this[s]
                if (p != null) {
                    if (p.side != turn) moves += Move(from, s)
                    break
                }
                moves += Move(from, s)
                if (!slides) break
                step++
            }
        }
    }

    private fun addPawnMoves(from: Square, moves: MutableList<Move>) {
        val dr = if (turn == Side.WHITE) 1 else -1
        fun add(to: Square) {
            if (to.rank == 0 || to.rank == 7) {
                for (k in listOf(Kind.QUEEN, Kind.ROOK, Kind.BISHOP, Kind.KNIGHT)) moves += Move(from, to, k)
            } else {
                moves += Move(from, to)
            }
        }
        val one = from.offset(0, dr)
        if (one != null && this[one] == null) {
            add(one)
            if (from.rank == (if (turn == Side.WHITE) 1 else 6)) {
                val two = from.offset(0, 2 * dr)!!
                if (this[two] == null) add(two)
            }
        }
        for (df in intArrayOf(-1, 1)) {
            val s = from.offset(df, dr) ?: continue
            val p = this[s]
            if (p != null) {
                if (p.side != turn) add(s)
            } else if (s == enPassant) {
                add(s)
            }
        }
    }

    private fun addCastling(king: Square, moves: MutableList<Move>) {
        val rank = if (turn == Side.WHITE) 0 else 7
        val base = if (turn == Side.WHITE) 0 else 2
        if (king != Square(4, rank) || isAttacked(king, turn.other)) return
        fun empty(vararg files: Int) = files.all { this[Square(it, rank)] == null }
        fun safe(vararg files: Int) = files.all { !isAttacked(Square(it, rank), turn.other) }
        val rook = Piece(turn, Kind.ROOK)
        if (castling[base] && this[Square(7, rank)] == rook && empty(5, 6) && safe(5, 6)) {
            moves += Move(king, Square(6, rank))
        }
        if (castling[base + 1] && this[Square(0, rank)] == rook && empty(1, 2, 3) && safe(2, 3)) {
            moves += Move(king, Square(2, rank))
        }
    }

    fun isCastling(move: Move): Boolean =
        this[move.from]?.kind == Kind.KING && kotlin.math.abs(move.from.file - move.to.file) == 2

    fun isEnPassant(move: Move): Boolean =
        this[move.from]?.kind == Kind.PAWN && move.to == enPassant && move.from.file != move.to.file

    /** Hamleyle alınan taş, yoksa null. */
    fun captured(move: Move): Kind? = if (isEnPassant(move)) Kind.PAWN else this[move.to]?.kind

    /** Hamlenin kurallara uygun olduğunu varsayar. */
    fun after(move: Move): Position {
        val piece = this[move.from] ?: return this
        val next = board.copyOf()
        val rights = castling.copyOf()
        if (isEnPassant(move)) next[Square(move.to.file, move.from.rank).index] = null
        if (isCastling(move)) {
            val short = move.to.file == 6
            val rookFrom = Square(if (short) 7 else 0, move.from.rank).index
            next[Square(if (short) 5 else 3, move.from.rank).index] = next[rookFrom]
            next[rookFrom] = null
        }
        next[move.from.index] = null
        next[move.to.index] = move.promotion?.let { Piece(piece.side, it) } ?: piece

        for (sq in intArrayOf(move.from.index, move.to.index)) {
            when (sq) {
                4 -> { rights[0] = false; rights[1] = false }
                60 -> { rights[2] = false; rights[3] = false }
                7 -> rights[0] = false
                0 -> rights[1] = false
                63 -> rights[2] = false
                56 -> rights[3] = false
            }
        }
        val doubleStep = piece.kind == Kind.PAWN && kotlin.math.abs(move.from.rank - move.to.rank) == 2
        return Position(
            next, turn.other, rights,
            if (doubleStep) Square(move.from.file, (move.from.rank + move.to.rank) / 2) else null,
            if (piece.kind == Kind.PAWN || captured(move) != null) 0 else halfmoves + 1,
            if (turn == Side.BLACK) fullmove + 1 else fullmove,
        )
    }

    val isInsufficientMaterial: Boolean
        get() {
            val others = board.filterNotNull().filter { it.kind != Kind.KING }
            return others.isEmpty() || (others.size == 1 && others[0].kind in listOf(Kind.BISHOP, Kind.KNIGHT))
        }

    companion object {
        private val KNIGHT_STEPS =
            listOf(1 to 2, 2 to 1, 2 to -1, 1 to -2, -1 to -2, -2 to -1, -2 to 1, -1 to 2)
        private val STRAIGHT = listOf(1 to 0, -1 to 0, 0 to 1, 0 to -1)
        private val DIAGONAL = listOf(1 to 1, 1 to -1, -1 to 1, -1 to -1)

        val START = of("rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1")!!

        fun of(fen: String): Position? {
            val parts = fen.split(" ")
            if (parts.size < 4) return null
            val rows = parts[0].split("/")
            if (rows.size != 8) return null
            val board = arrayOfNulls<Piece>(64)
            for ((i, row) in rows.withIndex()) {
                var file = 0
                for (ch in row) {
                    if (ch.isDigit()) {
                        file += ch.digitToInt()
                    } else {
                        val kind = Kind.of(ch.lowercaseChar())
                        if (file > 7 || kind == null) return null
                        board[(7 - i) * 8 + file] = Piece(if (ch.isUpperCase()) Side.WHITE else Side.BLACK, kind)
                        file++
                    }
                }
                if (file != 8) return null
            }
            return Position(
                board, if (parts[1] == "b") Side.BLACK else Side.WHITE,
                BooleanArray(4) { "KQkq"[it] in parts[2] }, Square.of(parts[3]),
                parts.getOrNull(4)?.toIntOrNull() ?: 0, parts.getOrNull(5)?.toIntOrNull() ?: 1,
            )
        }
    }
}
