package satranc

import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.TimeUnit

/**
 * Stockfish'i ayrı bir işlem olarak çalıştırır ve UCI ile konuşur. command: çalıştırılacak dosya ve ekleri.
 * Android arka plandaki işlemi kapatabilir; o zaman bir sonraki aramada yeniden başlatılır.
 */
class StockfishProcess(private val command: List<String>, private val startSeconds: Long = 20) : ChessEngine {
    private class Running(val process: Process) {
        /** Boş dize: işlem bitti. */
        val lines = LinkedBlockingQueue<String>()
        val input = process.outputStream.bufferedWriter()
    }

    private var running: Running? = null

    @Synchronized
    fun start() {
        if (running?.process?.isAlive == true) return
        close()
        val process = try {
            ProcessBuilder(command).redirectErrorStream(true).start()
        } catch (e: java.io.IOException) {
            throw EngineException("Stockfish açılamadı: ${e.message}")
        }
        val new = Running(process)
        running = new
        Thread({
            try {
                process.inputStream.bufferedReader().forEachLine { if (it.isNotEmpty()) new.lines.put(it) }
            } catch (_: java.io.IOException) {
                // İşlem kapanırken okuma yarıda kalabilir.
            }
            new.lines.put("")
        }, "stockfish").apply { isDaemon = true }.start()
        send("uci")
        send("isready")
        waitFor(startSeconds * 1000) { it == "readyok" }
    }

    @Synchronized
    override fun search(moves: List<String>, skill: Int, depth: Int?, milliseconds: Int, lines: Int): EngineResult =
        try {
            start()
            run(moves, skill, depth, milliseconds, lines)
        } catch (_: EngineException) {
            // Uygulama arka plandayken işlem kapatılmış olabilir: baştan başlat ve bir kez daha dene.
            close()
            start()
            run(moves, skill, depth, milliseconds, lines)
        }

    @Synchronized
    fun close() {
        running?.process?.destroy()
        running = null
    }

    private fun run(moves: List<String>, skill: Int, depth: Int?, milliseconds: Int, lines: Int): EngineResult {
        // Önceki derin analizden kalanlar zayıf seviyeyi güçlendirmesin.
        if (skill < 20) send("setoption name Clear Hash")
        send("setoption name Skill Level value $skill")
        send("setoption name MultiPV value $lines")
        send("position startpos" + if (moves.isEmpty()) "" else moves.joinToString(" ", " moves "))
        send("go movetime $milliseconds" + if (depth == null) "" else " depth $depth")
        val collector = LineCollector()
        val best = waitFor(milliseconds + 6000L) { line ->
            val words = line.split(" ")
            fun value(name: String) = words.getOrNull(words.indexOf(name) + 1).takeIf { name in words }
            // Alt ya da üst sınır olan puanlar kesin değildir.
            if (words[0] == "info" && "pv" in words && "lowerbound" !in words && "upperbound" !in words) {
                val score = words.getOrNull(words.indexOf("score") + 2)?.toIntOrNull()
                val move = value("pv")
                val at = value("depth")?.toIntOrNull()
                if (score != null && move != null && at != null) {
                    val isMate = value("score") == "mate"
                    collector.add(
                        at, value("multipv")?.toIntOrNull() ?: 1,
                        Line(move, if (isMate) null else score, if (isMate) score else null),
                    )
                }
            }
            words[0] == "bestmove"
        }
        return EngineResult(best.split(" ")[1], collector.lines)
    }

    private fun send(line: String) {
        val input = running?.input ?: throw EngineException("Stockfish çalışmıyor")
        try {
            input.write(line + "\n")
            input.flush()
        } catch (e: java.io.IOException) {
            throw EngineException("Stockfish kapandı: ${e.message}")
        }
    }

    private fun waitFor(milliseconds: Long, isLast: (String) -> Boolean): String {
        val lines = running?.lines ?: throw EngineException("Stockfish çalışmıyor")
        val end = System.nanoTime() + TimeUnit.MILLISECONDS.toNanos(milliseconds)
        while (true) {
            val line = lines.poll(end - System.nanoTime(), TimeUnit.NANOSECONDS)
                ?: throw EngineException("Stockfish yanıt vermedi")
            if (line.isEmpty()) throw EngineException("Stockfish kapandı")
            if (isLast(line)) return line
        }
    }
}
