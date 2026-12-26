package com.adayazilim.seslisatranc

import android.content.Context
import android.graphics.Color
import android.util.TypedValue
import android.view.Gravity
import android.view.ViewGroup
import android.widget.TextView
import satranc.Kind
import satranc.Move
import satranc.Phrases
import satranc.Piece
import satranc.Position
import satranc.Side
import satranc.Square

/** Tahta; TalkBack her kareyi "Fatsa üç, beyaz at" diye okur. Beyaz hep alttadır. */
class BoardView(context: Context) : ViewGroup(context) {
    // Sekizinci sıradan başlayarak satır satır: TalkBack de bu sırayla gezer.
    private val squares = (7 downTo 0).flatMap { rank -> (0..7).map { Square(it, rank) } }
    private var shown: Pair<Position, Move?>? = null

    init {
        contentDescription = "Tahta"
        for (s in squares) {
            addView(
                TextView(context).apply {
                    gravity = Gravity.CENTER
                    includeFontPadding = false
                    setTextColor(Color.BLACK)
                    importantForAccessibility = IMPORTANT_FOR_ACCESSIBILITY_YES
                    if (android.os.Build.VERSION.SDK_INT >= 28) isScreenReaderFocusable = true
                },
            )
        }
    }

    fun show(position: Position, lastMove: Move?) {
        if (shown == position to lastMove) return
        shown = position to lastMove
        for ((i, s) in squares.withIndex()) {
            val piece = position[s]
            val view = getChildAt(i) as TextView
            view.text = piece?.let(::symbol) ?: ""
            view.contentDescription = Phrases.square(s) + ", " +
                (piece?.let { "${Phrases.name(it.side)} ${Phrases.name(it.kind)}" } ?: "boş")
            view.setBackgroundColor(
                when {
                    s == lastMove?.from || s == lastMove?.to -> LAST
                    (s.file + s.rank) % 2 == 0 -> DARK
                    else -> LIGHT
                },
            )
        }
    }

    override fun onMeasure(widthSpec: Int, heightSpec: Int) {
        val side = MeasureSpec.getSize(widthSpec) / 8
        val exact = MeasureSpec.makeMeasureSpec(side, MeasureSpec.EXACTLY)
        for (i in 0 until childCount) {
            (getChildAt(i) as TextView).setTextSize(TypedValue.COMPLEX_UNIT_PX, side * 0.72f)
            getChildAt(i).measure(exact, exact)
        }
        setMeasuredDimension(side * 8, side * 8)
    }

    override fun onLayout(changed: Boolean, l: Int, t: Int, r: Int, b: Int) {
        val side = (r - l) / 8
        for (i in 0 until childCount) {
            val x = i % 8 * side
            val y = i / 8 * side
            getChildAt(i).layout(x, y, x + side, y + side)
        }
    }

    private companion object {
        val DARK = Color.rgb(181, 136, 99)
        val LIGHT = Color.rgb(240, 230, 215)
        val LAST = Color.rgb(255, 221, 51)

        /** U+FE0E: emoji değil, yazı biçimi. */
        fun symbol(p: Piece): String {
            val (white, black) = when (p.kind) {
                Kind.KING -> "♔" to "♚"
                Kind.QUEEN -> "♕" to "♛"
                Kind.ROOK -> "♖" to "♜"
                Kind.BISHOP -> "♗" to "♝"
                Kind.KNIGHT -> "♘" to "♞"
                Kind.PAWN -> "♙" to "♟"
            }
            return (if (p.side == Side.WHITE) white else black) + "\uFE0E"
        }
    }
}
