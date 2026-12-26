package satranc

import kotlin.math.exp

/** Stockfish'in bir hamle için verdiği puan; sırası gelenin gözünden, 100 = bir piyon. */
data class Line(val move: String, val centipawns: Int? = null, val mate: Int? = null)

/** lines: en iyiden başlayarak, istenen sayıda. */
data class EngineResult(val bestMove: String, val lines: List<Line>) {
    constructor(bestMove: String, centipawns: Int? = null, mate: Int? = null) :
        this(bestMove, listOf(Line(bestMove, centipawns, mate)))

    val centipawns: Int? get() = lines.firstOrNull()?.centipawns
    val mate: Int? get() = lines.firstOrNull()?.mate

    /** Sırası gelenin kazanma olasılığı, 0...100. Lichess'in formülü. */
    val winChance: Double
        get() = mate?.let { if (it > 0) 100.0 else 0.0 } ?: (100 / (1 + exp(-0.00368208 * (centipawns ?: 0))))
}

class EngineException(message: String) : Exception(message)

interface ChessEngine {
    /**
     * Sonuç gelene kadar bekler. skill: Stockfish "Skill Level", 0...20.
     * lines: puanı istenen en iyi hamle sayısı. Yanıt gelmezse EngineException atar.
     */
    fun search(moves: List<String>, skill: Int, depth: Int?, milliseconds: Int, lines: Int): EngineResult
}

/** Arama sürerken gelen satırları toplar. */
class LineCollector {
    private val byDepth = mutableMapOf<Int, MutableMap<Int, Line>>()

    fun add(depth: Int, rank: Int, line: Line) {
        byDepth.getOrPut(depth) { mutableMapOf() }[rank] = line
    }

    /** En çok satırı olan derinliklerin en derini: iki derinlik karışırsa aynı hamle iki kez çıkar. */
    val lines: List<Line>
        get() {
            val most = byDepth.values.maxOfOrNull { it.size } ?: return emptyList()
            val deepest = byDepth.filterValues { it.size == most }.maxBy { it.key }.value
            return deepest.toSortedMap().values.toList()
        }
}
