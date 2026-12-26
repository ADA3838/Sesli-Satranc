package satranc

/**
 * Konumdan açılış adını bulur. Adlar Lichess'in açık listesinden (CC0), aileleri Türkçedir.
 * family "Sicilya Savunması", name "Sicilya Savunması, Ejderha Varyantı"
 */
data class Opening(val family: String, val name: String) {
    companion object {
        private val byPosition: Map<String, Opening> by lazy {
            Opening::class.java.getResourceAsStream("/acilislar.tsv")!!.bufferedReader().useLines { lines ->
                lines.map { it.split("\t") }.filter { it.size == 3 }.associate { it[0] to Opening(it[1], it[2]) }
            }
        }

        /** Adı olan son konumunki: açılıştan çıkılınca ad kalır. */
        fun find(positions: List<Position>): Opening? =
            positions.take(41).asReversed().firstNotNullOfOrNull { byPosition[it.placementKey] }
    }
}
