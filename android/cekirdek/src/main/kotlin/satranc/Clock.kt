package satranc

/** increment: her hamleden sonra eklenen saniye. */
data class TimeControl(val minutes: Int, val increment: Int = 0)

/** Süreli oyunun saati. Oyuncunun süresi yalnız uygulama susup sıra ondayken işler. Süreler saniyedir. */
internal class Clock(
    val control: TimeControl,
    var player: Double = control.minutes * 60.0,
    var engine: Double = player,
) {
    var runningSince: Double? = null
        private set

    // Baştan bu kadar süresi olmayan oyunda uyarılmaz.
    private val warned = WARNINGS.filter { it >= player }.toMutableSet()

    fun left(now: Double): Double = maxOf(0.0, player - (runningSince?.let { maxOf(0.0, now - it) } ?: 0.0))

    fun run(now: Double) {
        if (runningSince == null) runningSince = now
    }

    fun pause(now: Double) {
        player = left(now)
        runningSince = null
    }

    /** Geçilen son eşik; her biri bir kez döner. */
    fun warning(now: Double): Int? {
        val passed = WARNINGS.filter { left(now) <= it && it !in warned }
        warned += passed
        return passed.minOrNull()
    }

    private companion object {
        val WARNINGS = listOf(60, 30, 10)
    }
}
