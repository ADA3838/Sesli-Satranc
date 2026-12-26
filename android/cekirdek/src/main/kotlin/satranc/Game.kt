// Oyunun akışı: cümleyi al, hamleyi ya da komutu uygula, söylenecek yanıtı döndür.
package satranc

import kotlin.math.abs
import kotlin.math.exp
import kotlin.random.Random

data class Reply(
    val text: String,
    val position: Position,
    val lastMove: Move?,
    /** Uygulama yanıt bekliyor. */
    val isQuestion: Boolean,
    val isAnalysis: Boolean,
    /** Söz anlaşılmadı ve bir şey değişmedi: konuşulmaz, kısa bir sesle belli edilir. */
    val isUnclear: Boolean,
    /** Yeni oyun ekranında hazır gelsin diye. */
    val level: Int,
    /** Puan, en iyi hamleler ve açılış adı: ekranda duracak ve text'ten sonra söylenecek olanlar. */
    val shownDetails: List<String> = emptyList(),
    val spokenDetails: List<String> = emptyList(),
    /** Bu yanıtla yeni bir oyun başladıysa seçimleri. */
    val started: GameChoice? = null,
    /** Yeni oyun için abonelik gerekiyor: ekran abonelik düğmesini gösterir. */
    val needsSubscription: Boolean = false,
    /** Oyun bu yanıtla bittiyse; her bitişte bir kez gelir. */
    val finished: FinishedGame? = null,
)

/** Yarım kalan oyun; uygulama kapansa da kaldığı yerden sürsün diye saklanır. Süreler saniyedir. */
data class SavedGame(
    val side: Side,
    val level: Int,
    val moves: List<String>,
    val control: TimeControl? = null,
    val playerLeft: Double = 0.0,
    val engineLeft: Double = 0.0,
) {
    /** "1|white|3|10|5|583.2|590.0|e2e4 e7e5"; süresiz oyunda dakika 0. */
    fun encoded(): String = listOf(
        "1", if (side == Side.WHITE) "white" else "black", level, control?.minutes ?: 0, control?.increment ?: 0,
        playerLeft, engineLeft, moves.joinToString(" "),
    ).joinToString("|")

    companion object {
        /** Bozuk ya da tanınmayan kayıtta null. */
        fun decode(text: String): SavedGame? {
            val f = text.split("|")
            if (f.size != 8 || f[0] != "1") return null
            val side = when (f[1]) {
                "white" -> Side.WHITE
                "black" -> Side.BLACK
                else -> return null
            }
            val minutes = f[3].toIntOrNull() ?: return null
            return SavedGame(
                side, f[2].toIntOrNull()?.takeIf { it in 1..8 } ?: return null, f[7].split(" ").filter { it.isNotEmpty() },
                if (minutes > 0) TimeControl(minutes, f[4].toIntOrNull() ?: return null) else null,
                f[5].toDoubleOrNull() ?: return null, f[6].toDoubleOrNull() ?: return null,
            )
        }
    }
}

sealed interface ClockEvent {
    data class Warning(val text: String) : ClockEvent
    data class Flag(val reply: Reply) : ClockEvent
}

/** Saniye; yalnız farkları anlamlıdır. */
fun nowSeconds(): Double = System.currentTimeMillis() / 1000.0

/** Yeni oyunun ayarları; null olanlar sorulur ya da önceki oyundaki gibi kalır. */
private data class Setup(val side: SideChoice? = null, val level: Int? = null, val clock: ClockChoice? = null)

/** Bir hamle dizisi ve içinde durulan yer. */
private class Board(
    val positions: MutableList<Position> = mutableListOf(Position.START),
    val moves: MutableList<Move> = mutableListOf(),
    var index: Int = 0,
) {
    val position: Position get() = positions[index]
    val shownPositions: List<Position> get() = positions.subList(0, index + 1)
    val shownMoves: List<Move> get() = moves.subList(0, index)

    fun copy() = Board(positions.toMutableList(), moves.toMutableList(), index)

    fun push(move: Move) {
        if (moves.getOrNull(index) == move) {
            index++
            return
        }
        // Geride başka bir hamle: oradan yeni bir devam yolu açılır.
        positions.subList(index + 1, positions.size).clear()
        moves.subList(index, moves.size).clear()
        positions += position.after(move)
        moves += move
        index++
    }

    fun pop() {
        positions.removeAt(positions.lastIndex)
        moves.removeAt(moves.lastIndex)
        index--
    }
}

/** Aynı anda tek iş parçacığından kullanılır; Stockfish düşünürken çağıran bekler. */
class Game(private val engine: ChessEngine, level: Int = 1) {
    private sealed interface Pending {
        class ConfirmMove(val move: Move) : Pending
        class Choose(val options: List<Move>) : Pending
        class ConfirmNew(val setup: Setup) : Pending
        class AskSide(val setup: Setup) : Pending
        class AskLevel(val setup: Setup) : Pending
        object ConfirmResign : Pending
        object ConfirmContinue : Pending
    }

    private class Level(val skill: Int, val depth: Int, val milliseconds: Int)

    /** Uzun işlerden önce söylenir. */
    var announce: (String) -> Unit = {}

    private var game = Board()

    /** null değilse analiz tahtası açık; oyun olduğu gibi bekler. */
    private var analysis: Board? = null
    private var player = Side.WHITE
    private var level = level.coerceIn(1, LEVELS.size)
    private var clock: Clock? = null
    /** Her hamleden sonra verilecek bilgiler ve hamle onayı. */
    var preferences = Preferences()

    /** false: abonelik yok, yeni oyun başlatılamaz. Sürmekte olan oyun yine de sonuna kadar oynanır. */
    @Volatile
    var canStart = true

    private class Detail(val text: String, val delivery: Delivery, val isNew: Boolean)

    private var details = emptyList<Detail>()
    private var openingName: String? = null
    private var pending: Pending? = null
    private var result: String? = null
        set(value) {
            field = value
            isEndTold = false
        }
    private var isEndTold = false
    private var lastText = ""

    private val board: Board get() = analysis ?: game
    private val position: Position get() = board.position

    fun welcome(saved: SavedGame? = null): Reply {
        if (saved != null && restore(saved)) {
            pending = Pending.ConfirmContinue
            return say(
                "Yarım kalan oyunun var: seviye $level, ${Phrases.name(player)} sensin, " +
                    "${position.fullmove}. hamledesin. Devam edelim mi?",
                question = true,
            )
        }
        if (!canStart) return offer("Sesli satranç, rakibin Stockfish. ")
        pending = Pending.AskSide(Setup())
        return say(
            "Sesli satranç, rakibin Stockfish. Beyaz mı, siyah mı, rastgele mi olmak istersin? " +
                "Neler söyleyebileceğini duymak için yardım de.",
            question = true,
        )
    }

    /** Saklanacak yarım oyun; oyun başlamadıysa ya da bittiyse null. */
    fun saved(now: Double = nowSeconds()): SavedGame? {
        if (result != null || game.moves.isEmpty() || game.position.turn != player) return null
        val clock = clock
        return SavedGame(
            player, level, game.moves.map { it.uci }, clock?.control, clock?.left(now) ?: 0.0, clock?.engine ?: 0.0,
        )
    }

    private fun restore(saved: SavedGame): Boolean {
        val board = Board()
        for (uci in saved.moves) {
            val move = Move.of(uci)?.takeIf { it in board.position.legalMoves } ?: return false
            board.push(move)
        }
        if (board.moves.isEmpty() || board.position.turn != saved.side || board.position.legalMoves.isEmpty()) return false
        if (saved.control != null && saved.playerLeft <= 0) return false
        game = board
        player = saved.side
        level = saved.level
        clock = saved.control?.let { Clock(it, saved.playerLeft, saved.engineLeft) }
        return true
    }

    private fun offer(intro: String = ""): Reply = say(
        "${intro}Yeni oyun için abonelik gerekiyor.",
    ).copy(needsSubscription = true)

    /** Ses tanımanın bulduğu seçenekler, en olasısı başta. heardAt: kişinin sustuğu an. */
    fun handle(hypotheses: List<String>, heardAt: Double = nowSeconds()): Reply {
        clock?.pause(heardAt)
        flagged()?.let { return it }
        return try {
            respond(hypotheses.filter { Turkish.tokens(it).isNotEmpty() })
        } catch (_: EngineException) {
            say("Stockfish yanıt vermedi. Tekrar dene ya da yeni oyun de.")
        }
    }

    // Saat

    /**
     * Rakibin hamlesi söylendi, sıra oyuncuda: süre işlemeye başlar. Lichess'teki gibi ilk hamleler beklenir.
     * Oyun sürerken sorulan "doğru mu?" gibi sorular süreyi durdurmaz.
     */
    fun startClock(now: Double = nowSeconds()) {
        val isChoosingGame = pending is Pending.AskSide || pending is Pending.AskLevel || pending is Pending.ConfirmContinue
        if (result == null && analysis == null && !isChoosingGame && position.turn == player && game.moves.size >= 2) {
            clock?.run(now)
        }
    }

    /** Saniyede bir iki kez çağrılır. */
    fun tick(now: Double = nowSeconds()): ClockEvent? {
        val clock = clock?.takeIf { it.runningSince != null } ?: return null
        if (clock.left(now) <= 0) {
            clock.pause(now)
            return flagged()?.let { ClockEvent.Flag(it) }
        }
        return clock.warning(now)?.let { ClockEvent.Warning("${Phrases.time(it.toDouble())} kaldı.") }
    }

    /** Ekran için oyuncunun ve rakibin kalan süresi; süresiz oyunda null. */
    fun clockTimes(now: Double = nowSeconds()): Pair<Double, Double>? = clock?.let { it.left(now) to it.engine }

    private fun flagged(): Reply? {
        val clock = clock
        if (result != null || clock == null || clock.player > 0) return null
        pending = null
        // Lichess'te de mat edecek taşı olmayan rakip süreyle kazanamaz.
        val bare = Kind.entries.all {
            it == Kind.KING || game.position.squares(Piece(player.other, it)).isEmpty()
        }
        val text = if (bare) "Süren bitti, rakibin mat edecek taşı olmadığı için oyun berabere."
        else "Süren bitti, oyunu Stockfish kazandı."
        result = text
        return say(text)
    }

    private fun clockText(): String {
        val clock = clock ?: return "Bu oyun süresiz."
        return "Senin ${Phrases.time(clock.player)}, rakibin ${Phrases.time(clock.engine)} süresi var."
    }

    // Anlama

    private fun respond(heard: List<String>): Reply {
        if (heard.isEmpty()) return reply(lastText, unclear = true)

        pending?.let { question ->
            if (Turkish.command(heard[0]) == Command.Plain.REPEAT_LAST) return reply(lastText, question = true)
            pending = null
            for (text in heard) resolve(question, text)?.let { return it }
            // Yanıt anlaşılmadıysa soru unutulmaz.
            if (heard.all { Turkish.command(it) == null && Turkish.move(it, position) == MoveResult.NotAMove }) {
                pending = question
                return reply(lastText, question = true)
            }
        }

        var firstIllegal: Spoken? = null
        for ((i, text) in heard.withIndex()) {
            val command = Turkish.command(text)
            if (command != null) {
                // İlk seçenek bir hamleydiyse, sonraki seçenekteki komuta atlama.
                if (firstIllegal != null) break
                return run(command)
            }
            when (val found = Turkish.move(text, position)) {
                is MoveResult.Legal -> {
                    over?.let { return say(it) }
                    val asks = found.uncertain || i > 0 || (preferences.confirmsMoves && analysis == null)
                    return if (asks) confirm(found.move) else play(found.move)
                }
                is MoveResult.Ambiguous -> if (i == 0) {
                    // "At" sözü ilk seçenekte kaçmış, bir başkasında duyulmuş olabilir: evet ya da hayır yeter.
                    if (over == null && kinds(found.moves).size > 1) {
                        heard.drop(1).firstNotNullOfOrNull { (Turkish.move(it, position) as? MoveResult.Legal)?.move }
                            ?.takeIf { it in found.moves }?.let { return confirm(it) }
                    }
                    return ask(found.moves)
                }
                is MoveResult.Illegal -> firstIllegal = firstIllegal ?: found.spoken
                MoveResult.NotAMove -> {}
            }
        }
        val spoken = firstIllegal ?: return reply(lastText, unclear = true)
        return say(over ?: explain(spoken))
    }

    /** Oyun bittiyse söylenecek söz; analizde hamle hep yapılabilir. */
    private val over: String?
        get() = result?.takeIf { analysis == null }
            ?.let { "$it Yeni oyun için yeni oyun, bu oyunu incelemek için analiz de." }

    /** null dönerse cümle yeni bir istek olarak işlenir. */
    private fun resolve(question: Pending, text: String): Reply? {
        val answer = Turkish.command(text)
        val isYes = answer == Command.Plain.YES
        val isNo = answer == Command.Plain.NO
        return when (question) {
            is Pending.ConfirmMove -> when {
                isYes -> play(question.move)
                isNo -> say("Tamam, oynamadım. Hamleni yeniden söyle.")
                else -> null
            }
            is Pending.Choose -> {
                if (isNo) return say("Tamam. Hamleni yeniden söyle.")
                if (isYes) {
                    // "At mı, piyon mu?" sorusuna evet yanıt değildir.
                    pending = question
                    return reply(lastText, question = true)
                }
                if (answer != null) return null
                val left = Turkish.narrow(question.options, text, position)
                when {
                    left.size == 1 -> play(left[0])
                    left.size > 1 && left.size < question.options.size -> ask(left)
                    else -> null
                }
            }
            is Pending.ConfirmNew -> when {
                isYes -> prepare(question.setup)
                isNo -> say("Tamam, oyuna devam. Sıra sende.")
                else -> null
            }
            is Pending.AskSide -> {
                val setup = question.setup
                when {
                    answer is Command.ChooseSide -> prepare(setup.copy(side = answer.side))
                    answer == Command.Plain.SAME ->
                        prepare(setup.copy(side = if (player == Side.WHITE) SideChoice.WHITE else SideChoice.BLACK))
                    answer is Command.SetLevel -> prepare(setup.copy(level = answer.level))
                    answer is Command.NewGame ->
                        prepare(Setup(answer.side, answer.level ?: setup.level, answer.clock ?: setup.clock))
                    else -> null
                }
            }
            is Pending.AskLevel -> {
                val setup = question.setup
                val n = Turkish.numbers(text).firstOrNull()
                when {
                    answer == Command.Plain.SAME -> prepare(setup.copy(level = level))
                    answer is Command.NewGame ->
                        prepare(Setup(answer.side ?: setup.side, answer.level, answer.clock ?: setup.clock))
                    n == null || Turkish.parse(text).squares.isNotEmpty() -> null
                    n in 1..LEVELS.size -> prepare(setup.copy(level = n))
                    else -> {
                        pending = question
                        say("Seviye birden sekize kadar olabilir. Kaçıncı seviye?", question = true)
                    }
                }
            }
            Pending.ConfirmResign -> when {
                // "Bitir" diye yineleyen kişi de evet demiştir.
                isYes || answer == Command.Plain.RESIGN -> {
                    result = "Oyunu bıraktın."
                    say(
                        "Oyun bitti. Hatalarını dinlemek için hatalarım, incelemek için analiz, " +
                            "yeniden oynamak için yeni oyun de.",
                    )
                }
                isNo -> say("Tamam, oyuna devam. Sıra sende.")
                else -> null
            }
            Pending.ConfirmContinue -> when {
                isYes -> {
                    updateDetails()
                    val last = Phrases.move(game.moves.last(), game.positions[game.index - 1])
                    say("Rakibin son hamlesi: $last. ${turnText()}")
                }
                isNo -> {
                    game = Board()
                    clock = null
                    prepare(Setup())
                }
                else -> null
            }
        }
    }

    private fun confirm(move: Move): Reply {
        pending = Pending.ConfirmMove(move)
        return say("${Phrases.move(move, position)}, doğru mu?", question = true)
    }

    private fun kinds(options: List<Move>): List<Kind> {
        val found = options.map { position[it.from]!!.kind }
        return listOf(Kind.KNIGHT, Kind.BISHOP, Kind.ROOK, Kind.QUEEN, Kind.KING, Kind.PAWN).filter { it in found }
    }

    private fun ask(options: List<Move>): Reply {
        over?.let { return say(it) }
        pending = Pending.Choose(options)
        if (options.all(position::isCastling)) return say("Kısa rok mu, uzun rok mu?", question = true)
        val kinds = kinds(options)
        if (kinds.size > 1) {
            val names = kinds.joinToString(", ") {
                val ask = if (it == Kind.KNIGHT || it == Kind.KING) "mı" else if (it == Kind.PAWN) "mu" else "mi"
                "${Phrases.name(it)} $ask"
            }
            return say("${Phrases.square(options[0].to)}: $names?", question = true)
        }
        val names = options.map { "${Phrases.square(it.from)} karesindeki ${Phrases.name(position[it.from]!!.kind)}" }
        return say("Hangisi? ${names.joinToString(", ya da ")}.", question = true)
    }

    private fun explain(s: Spoken): String {
        if (s.saysCastle) return "Şu an o rok yapılamaz."
        val to = s.squares.lastOrNull() ?: return "O hamle yapılamaz."
        val piece = s.piece
        val what = (if (piece == null) "" else Phrases.capitalized(Phrases.name(piece)) + " ") + Phrases.square(to)
        val target = position[to]
        val mover = position.turn
        val why = when {
            target?.side == mover -> "Orada kendi ${Phrases.name(target.kind)} taşın var."
            s.capture && target == null -> "Orada alınacak taş yok."
            position.isCheck -> "Şahın tehdit altında, önce onu kurtarmalısın."
            piece != null && position.squares(Piece(mover, piece)).isEmpty() ->
                "Tahtada ${Phrases.name(piece)} taşın yok."
            else -> "Bu taş oraya gidemez."
        }
        return "$what oynanamaz. $why"
    }

    // Oynama

    private fun push(move: Move) {
        game.push(move)
        result = outcome(game.position, game.shownPositions)
    }

    private fun outcome(p: Position, positions: List<Position>): String? {
        if (p.legalMoves.isEmpty()) {
            if (!p.isCheck) return "Pat, oyun berabere."
            return if (p.turn == player) "Mat oldun, oyunu Stockfish kazandı." else "Mat ettin, tebrikler!"
        }
        if (p.isInsufficientMaterial) return "Mat edecek taş kalmadı, oyun berabere."
        if (p.halfmoves >= 100) return "Elli hamle kuralıyla oyun berabere."
        val key = p.repetitionKey
        if (positions.count { it.repetitionKey == key } >= 3) return "Aynı konum üç kez oluştu, oyun berabere."
        return null
    }

    private fun play(move: Move): Reply {
        analysis?.let {
            it.push(move)
            return showAnalysis()
        }
        if (!canStart && game.moves.isEmpty()) return offer()
        val mine = Phrases.move(move, position)
        push(move)
        result?.let { return say("$mine. $it") }
        try {
            val text = "$mine. ${engineMove()}"
            clock?.let { if (game.moves.size > 2) it.player += it.control.increment }
            updateDetails()
            return say(text, speaksDetails = true)
        } catch (e: EngineException) {
            // Hamle tahtada yarım kalmasın: sıra yeniden oyuncuya geçer.
            game.pop()
            throw e
        }
    }

    private fun engineMove(): String {
        val l = LEVELS[level - 1]
        // Stockfish kendi süresini de bitirmesin.
        val limit = clock?.let { maxOf(20, (it.engine * 1000 / 20).toInt()) } ?: Int.MAX_VALUE
        val started = nowSeconds()
        val found = engine.search(game.moves.map { it.uci }, l.skill, l.depth, minOf(l.milliseconds, limit), 1)
        val move = checked(found.bestMove, game.position)
        clock?.let {
            if (game.moves.size >= 2) it.engine = maxOf(1.0, it.engine - (nowSeconds() - started)) + it.control.increment
        }
        val text = "Rakip: ${Phrases.move(move, game.position)}."
        push(move)
        return result?.let { "$text $it" } ?: text
    }

    /** Seçilen bilgileri oyunun son konumu için yeniler. Bulunamayan bilgi oyunu durdurmaz. */
    private fun updateDetails() {
        details = emptyList()
        if (result != null || analysis != null || game.moves.isEmpty()) return
        val wantsMoves = preferences.bestMoves != Delivery.OFF
        if (preferences.score != Delivery.OFF || wantsMoves) {
            try {
                val lines = analyse(
                    if (wantsMoves) 1000 else 500, lines = if (wantsMoves) preferences.bestCount else 1,
                ).lines
                lines.firstOrNull()?.let { details += Detail("Puan: ${score(it)}.", preferences.score, true) }
                if (wantsMoves) details += Detail(bestMovesText(lines), preferences.bestMoves, true)
            } catch (_: EngineException) {
                // Bilgi bu hamlede eksik kalır.
            }
        }
        Opening.find(game.shownPositions)?.let {
            // Açılışın adı yazıda durur, yalnız değişince söylenir.
            details += Detail("Açılış: ${it.name}.", preferences.opening, it.name != openingName)
            openingName = it.name
        }
    }

    private fun checked(uci: String, p: Position): Move =
        Move.of(uci)?.takeIf { it in p.legalMoves } ?: throw EngineException("Beklenmeyen hamle: $uci")

    // Yeni oyun

    /** Eksik ayarları sorar, hepsi tamamsa oyunu başlatır. */
    private fun prepare(setup: Setup): Reply {
        if (!canStart) return offer()
        analysis = null
        if (setup.side == null) {
            pending = Pending.AskSide(setup)
            return say("Beyaz mı, siyah mı, rastgele mi?", question = true)
        }
        if (setup.level == null) {
            pending = Pending.AskLevel(setup)
            return say("Kaçıncı seviye? Bir en kolay, sekiz en zor.", question = true)
        }
        player = when (setup.side) {
            SideChoice.WHITE -> Side.WHITE
            SideChoice.BLACK -> Side.BLACK
            SideChoice.RANDOM -> if (Random.nextBoolean()) Side.WHITE else Side.BLACK
        }
        level = setup.level
        clock = when (val choice = setup.clock) {
            is ClockChoice.Timed -> Clock(choice.control)
            ClockChoice.Untimed -> null
            null -> clock?.let { Clock(it.control) }
        }
        game = Board()
        result = null
        details = emptyList()
        openingName = null
        var intro = "Yeni oyun, seviye $level, ${Phrases.name(player)} sensin."
        clock?.control?.let {
            intro += " Süre ${it.minutes} dakika"
            intro += if (it.increment > 0) ", hamle başına ${it.increment} saniye ek." else "."
        }
        val started = GameChoice(setup.side, level, clock?.control)
        if (player == Side.WHITE) return say("$intro Hamleni söyle.", started = started)
        val first = engineMove()
        updateDetails()
        return say("$intro $first", speaksDetails = true, started = started)
    }

    // Analiz

    /** "3. hamle, siyah: At Fatsa altı. +0,2." */
    private fun showAnalysis(intro: String? = null): Reply {
        val board = analysis ?: return say("Analiz kapalı.")
        val parts = mutableListOf<String>()
        if (intro != null) parts += intro
        if (board.index == 0) {
            parts += "Başlangıç konumu."
        } else {
            val before = board.positions[board.index - 1]
            parts += "${before.fullmove}. hamle, ${Phrases.name(before.turn)}: " +
                "${Phrases.move(board.moves[board.index - 1], before)}."
        }
        if (board.position.legalMoves.isEmpty()) {
            if (!board.position.isCheck) parts += "Pat."
        } else {
            analyse(400).lines.firstOrNull()?.let { parts += Phrases.capitalized(score(it)) + "." }
        }
        return say(parts.joinToString(" "))
    }

    private fun moveTo(index: Int): Reply {
        val board = analysis ?: return say("İleri geri gitmek için önce analiz de.")
        if (index < 0 && board.index == 0) return say("Zaten baştasın.")
        if (index > board.moves.size && board.index == board.moves.size) return say("Zaten sondasın.")
        board.index = index.coerceIn(0, board.moves.size)
        return showAnalysis()
    }

    // Komutlar

    private fun run(command: Command): Reply = when (command) {
        is Command.NewGame -> {
            val setup = Setup(command.side, command.level, command.clock)
            if (canStart && game.moves.isNotEmpty() && result == null) {
                pending = Pending.ConfirmNew(setup)
                say("Bu oyun bitecek. Yeni oyuna başlayayım mı?", question = true)
            } else {
                prepare(setup)
            }
        }
        is Command.ChooseSide -> run(Command.NewGame(side = command.side))
        is Command.Step -> moveTo(board.index + command.count)
        is Command.GoToMove -> moveTo(command.number * 2 - 1)
        is Command.SetLevel -> {
            level = command.level
            say("Seviye $level.")
        }
        is Command.BestMoves -> bestMoves(command.count)
        is Command.SquareInfo -> {
            val name = Phrases.square(command.square)
            val p = position[command.square]
            say(if (p == null) "$name boş." else "$name: ${Phrases.name(p.side)} ${Phrases.name(p.kind)}.")
        }
        is Command.Pieces -> say(Phrases.pieces(command.side, position, command.kind))
        is Command.WhereIs -> {
            val sides = when (command.mine) {
                true -> listOf(player)
                false -> listOf(player.other)
                null -> listOf(player, player.other)
            }
            say(sides.joinToString(" ") { Phrases.pieces(it, position, command.kind) })
        }
        is Command.Plain -> run(command)
    }

    private fun run(command: Command.Plain): Reply = when (command) {
        Command.Plain.ANALYSIS -> if (analysis != null) {
            showAnalysis()
        } else {
            analysis = game.copy()
            showAnalysis(
                "Analiz. Geri, ileri, başa dön ya da on ikinci hamleye git de; " +
                    "iki taraf için de hamle söyleyebilirsin. Çıkmak için oyuna dön de.",
            )
        }
        Command.Plain.LEAVE_ANALYSIS -> if (analysis == null) {
            say(over ?: turnText())
        } else {
            analysis = null
            say("Oyuna döndün. ${over ?: turnText()}")
        }
        Command.Plain.GO_TO_START -> moveTo(if (analysis?.index == 0) -1 else 0)
        Command.Plain.GO_TO_END -> moveTo(board.moves.size)
        Command.Plain.OPENING -> say(
            Opening.find(board.shownPositions)?.let { "Açılış: ${it.name}." }
                ?: "Bu konum için bilinen bir açılış adı yok.",
        )
        Command.Plain.CLOCK -> say(clockText())
        Command.Plain.EVALUATE -> if (position.legalMoves.isEmpty()) {
            say(over ?: "Bu konumda hamle yok.")
        } else {
            val line = analyse(1000).lines.firstOrNull() ?: throw EngineException("Puan gelmedi")
            say(Phrases.capitalized(score(line)) + ".")
        }
        Command.Plain.READ_BOARD -> say(
            Phrases.pieces(Side.WHITE, position) + " " + Phrases.pieces(Side.BLACK, position) + " " + turnText(),
        )
        Command.Plain.LAST_MOVE -> {
            val last = board.shownMoves.lastOrNull()
            if (last == null) {
                say("Henüz hamle yapılmadı.")
            } else {
                val before = board.positions[board.index - 1]
                say("${Phrases.capitalized(who(before.turn))}: ${Phrases.move(last, before)}.")
            }
        }
        Command.Plain.HISTORY -> if (board.index == 0) {
            say("Henüz hamle yapılmadı.")
        } else {
            val texts = board.shownMoves.indices.toList().takeLast(5).map { i ->
                "${who(board.positions[i].turn)} ${Phrases.move(board.moves[i], board.positions[i])}"
            }
            say("Son hamleler: ${texts.joinToString(". ")}.")
        }
        Command.Plain.TAKE_BACK -> if (analysis != null) moveTo(board.index - 1) else takeBack()
        Command.Plain.WHOSE_TURN -> say(over ?: turnText())
        Command.Plain.REPEAT_LAST -> reply(lastText)
        Command.Plain.RESIGN -> {
            val over = over
            when {
                analysis != null -> run(Command.Plain.LEAVE_ANALYSIS)
                over != null -> say(over)
                game.moves.isEmpty() -> say("Oyun henüz başlamadı.")
                else -> {
                    pending = Pending.ConfirmResign
                    say("Oyunu bitireyim mi?", question = true)
                }
            }
        }
        Command.Plain.REVIEW -> review()
        Command.Plain.HELP -> say(HELP)
        Command.Plain.YES, Command.Plain.NO, Command.Plain.SAME ->
            say("Sana bir şey sormamıştım. ${over ?: turnText()}")
    }

    private fun bestMoves(count: Int): Reply {
        if (position.legalMoves.isEmpty()) return say(over ?: "Bu konumda hamle yok.")
        return say(bestMovesText(analyse(1500, lines = count).lines))
    }

    private fun bestMovesText(lines: List<Line>): String {
        val texts = lines.map {
            "${Phrases.move(checked(it.move, position), position)}, ${score(it)}"
        }
        if (texts.isEmpty()) throw EngineException("Puan gelmedi")
        if (texts.size == 1) return "En iyi hamle: ${texts[0]}."
        return "En iyi ${texts.size} hamle. " +
            texts.withIndex().joinToString(" ") { (i, text) -> "${i + 1}: $text." }
    }

    /** Analizde "sen" ve "rakip" yerine renk söylenir. */
    private fun who(side: Side): String =
        if (analysis != null) Phrases.name(side) else if (side == player) "sen" else "rakip"

    private fun turnText(): String =
        if (analysis != null) {
            "Sıra ${if (position.turn == Side.WHITE) "beyazda" else "siyahta"}." +
                if (position.isCheck) " Şah tehdit altında." else ""
        } else {
            "Sıra ${if (position.turn == player) "sende" else "rakipte"}." +
                if (position.isCheck) " Şah altındasın." else ""
        }

    private fun takeBack(): Reply {
        if (game.moves.size < (if (player == Side.WHITE) 1 else 2)) return say("Geri alınacak hamle yok.")
        // Süresi biten oyun hamle geri alınarak sürdürülemez.
        clock?.let { if (it.player <= 0) return say(over ?: turnText()) }
        // Sıra yeniden oyuncuya gelene kadar: bir ya da iki yarım hamle.
        do game.pop() while (game.position.turn != player)
        result = null
        val last = game.moves.lastOrNull()?.let {
            " Rakibin son hamlesi: ${Phrases.move(it, game.positions[game.index - 1])}."
        }
        updateDetails()
        return say("Hamleni geri aldım.${last ?: ""} Sıra sende.")
    }

    private fun analyse(milliseconds: Int, moves: List<Move> = board.shownMoves, lines: Int = 1): EngineResult =
        engine.search(moves.map { it.uci }, 20, null, milliseconds, lines)

    /** Lichess'teki gibi hep beyazın gözünden: "+1,2" beyaz, "−1,2" siyah önde. */
    private fun score(line: Line): String {
        val sign = if (position.turn == Side.WHITE) 1 else -1
        val mate = line.mate ?: return Phrases.score((line.centipawns ?: 0) * sign)
        return "${Phrases.name(if (mate * sign > 0) Side.WHITE else Side.BLACK)} ${abs(mate)} hamlede mat ediyor"
    }

    // Oyun sonu yorumu

    private class Mistake(val index: Int, val drop: Double, val best: Move)

    private fun review(): Reply {
        val moves = game.moves.toList()
        val positions = game.positions.toList()
        val mine = moves.indices.filter { positions[it].turn == player }
        if (mine.isEmpty()) return say("Henüz hamle yapmadın.")
        announce("Oyunu inceliyorum, biraz bekle.")
        val mistakes = mutableListOf<Mistake>()
        for (i in mine) {
            val before = analyse(200, moves.subList(0, i))
            val best = Move.of(before.bestMove) ?: continue
            if (best == moves[i]) continue
            val next = positions[i + 1]
            val after = when {
                next.legalMoves.isNotEmpty() -> 100 - winChance(analyse(200, moves.subList(0, i + 1)))
                next.isCheck -> 100.0
                else -> 50.0
            }
            val drop = winChance(before) - after
            if (drop >= 5) mistakes += Mistake(i, drop, best)
        }
        if (mistakes.isEmpty()) return say("Belirgin bir hatanı bulmadım.")
        val texts = mistakes.sortedByDescending { it.drop }.take(3).sortedBy { it.index }.map { m ->
            val p = positions[m.index]
            val how = if (m.drop >= 15) "ciddi bir hataydı" else if (m.drop >= 10) "hataydı" else "zayıf bir hamleydi"
            "${p.fullmove}. hamlede ${Phrases.move(moves[m.index], p)} $how. Daha iyisi: ${Phrases.move(m.best, p)}."
        }
        val intro = "${mistakes.size} hatalı hamle buldum" +
            if (mistakes.size > 3) ", en önemli üçü şunlar." else "."
        return say("$intro ${texts.joinToString(" ")}")
    }

    // Yanıt

    private fun say(
        text: String, question: Boolean = false, speaksDetails: Boolean = false, started: GameChoice? = null,
    ): Reply {
        lastText = text
        val spoken = if (speaksDetails && result == null) details.filter { it.isNew && it.delivery.isSpoken } else emptyList()
        return reply(text, question).copy(spokenDetails = spoken.map { it.text }, started = started)
    }

    private fun reply(text: String, question: Boolean = false, unclear: Boolean = false): Reply {
        // Bilgiler oyunun son konumunundur; analizde ya da biten oyunda eskimiş olur.
        val shown = if (analysis == null && result == null) details.filter { it.delivery.isShown } else emptyList()
        val ended = result?.takeIf { !isEndTold && game.moves.isNotEmpty() }
        isEndTold = isEndTold || ended != null
        return Reply(
            text, position, board.shownMoves.lastOrNull(), question, analysis != null, unclear, level,
            shownDetails = shown.map { it.text },
            finished = ended?.let { FinishedGame(player, level, game.moves.map { it.uci }, it) },
        )
    }

    private companion object {
        /** Lichess'teki gibi 1'den 8'e; ilk seviyeler hem zayıf hem sığ düşünür. */
        val LEVELS = listOf(
            Level(0, 1, 50), Level(1, 2, 100), Level(3, 4, 150), Level(6, 6, 200),
            Level(9, 8, 300), Level(12, 10, 500), Level(16, 14, 800), Level(20, 22, 1500),
        )

        const val HELP = "Hamle için taşı ve kareyi söyle: At Fatsa üç, Edirne dört, kısa rok. " +
            "Sütunlar: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay. " +
            "Şunları da sorabilirsin: en iyi üç hamle, en iyi beş hamle, kim önde, Bolu dörtte ne var, " +
            "atlarım nerede, tahtayı oku, beyaz taşlar, son hamle, tekrar söyle, geri al, hangi açılış, ne kadar sürem kaldı, hatalarım, analiz. " +
            "Yeni oyun için: yeni oyun, seviye beş, siyah benim, on dakika artı beş saniye. " +
            "Oyunu bırakmak için: oyunu bitir. Puanda artı beyazın, eksi siyahın önde olduğunu gösterir."

        /** Sırası gelenin kazanma olasılığı, 0...100. Lichess'in formülü. */
        fun winChance(r: EngineResult): Double {
            r.mate?.let { return if (it > 0) 100.0 else 0.0 }
            return 100 / (1 + exp(-0.00368208 * (r.centipawns ?: 0)))
        }
    }
}
