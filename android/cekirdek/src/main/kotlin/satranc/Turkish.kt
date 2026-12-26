// Türkçe söylenen hamleleri ve komutları anlar.
package satranc

import java.text.Normalizer

sealed interface Command {
    data class NewGame(val level: Int? = null, val side: SideChoice? = null, val clock: ClockChoice? = null) : Command
    /** Renk sorusuna tek başına yanıt: "siyah", "rastgele" */
    data class ChooseSide(val side: SideChoice) : Command
    /** Analizde yarım hamle sayısı; geri eksidir. */
    data class Step(val count: Int) : Command
    data class GoToMove(val number: Int) : Command
    data class SetLevel(val level: Int) : Command
    data class BestMoves(val count: Int) : Command
    data class SquareInfo(val square: Square) : Command
    /** kind null ise bütün taşlar; mine null ise iki taraf. */
    data class WhereIs(val kind: Kind?, val mine: Boolean?) : Command
    /** "beyaz taşlar", "siyah atlar nerede" */
    data class Pieces(val side: Side, val kind: Kind?) : Command
    enum class Plain : Command {
        CLOCK, OPENING, SAME, ANALYSIS, LEAVE_ANALYSIS, GO_TO_START, GO_TO_END, EVALUATE, READ_BOARD, LAST_MOVE,
        HISTORY, TAKE_BACK, REVIEW, REPEAT_LAST, HELP, RESIGN, WHOSE_TURN, YES, NO,
    }
}

enum class SideChoice { WHITE, BLACK, RANDOM }

sealed interface ClockChoice {
    data class Timed(val control: TimeControl) : ClockChoice
    data object Untimed : ClockChoice
}

sealed interface MoveResult {
    /** uncertain: bir sözcük tahminle eşleşti, oynamadan önce sorulmalı. */
    data class Legal(val move: Move, val uncertain: Boolean) : MoveResult
    data class Ambiguous(val moves: List<Move>) : MoveResult
    data class Illegal(val spoken: Spoken) : MoveResult
    data object NotAMove : MoveResult
}

/** Bir cümleden çıkan hamle parçaları. */
data class Spoken(
    val piece: Kind? = null,
    val squares: List<Square> = emptyList(),
    val fromFile: Int? = null,
    val capture: Boolean = false,
    val promotion: Kind? = null,
    /** true kısa rok, false uzun rok */
    val castleShort: Boolean? = null,
    val saysCastle: Boolean = false,
    /** Karenin önünde "at" sözünün yanlış duyulmuş hali var: "ad Fatsa üç" */
    val soundsLikeKnight: Boolean = false,
    val uncertain: Boolean = false,
)

object Turkish {
    /** Her sütun için ilk sözcük, uygulamanın kendi söylediği sözcüktür. */
    val fileWords = listOf(
        listOf("ankara", "adana", "antalya", "amasya"),
        listOf("bolu", "bursa", "balıkesir", "batman"),
        listOf("ceyhan", "cide", "cizre", "çanakkale", "çorum"),
        listOf("denizli", "diyarbakır", "düzce"),
        listOf("edirne", "erzurum", "elazığ", "eskişehir"),
        listOf("fatsa", "fethiye", "foça"),
        listOf("giresun", "gaziantep", "gebze"),
        listOf("hatay", "hopa", "hakkari"),
    )
    private val letterNames = listOf(
        listOf("a"), listOf("b", "be"), listOf("c", "ce", "ç"), listOf("d", "de"), listOf("e"), listOf("f", "fe"),
        listOf("g", "ge"), listOf("h", "he", "ha", "haş"),
    )
    private val rankStems = listOf(
        listOf("1", "bir"), listOf("2", "iki"), listOf("3", "üç", "uç"), listOf("4", "dört", "dörd", "dort"),
        listOf("5", "beş", "bes"), listOf("6", "altı", "alti"), listOf("7", "yedi"), listOf("8", "sekiz"),
    )
    private val suffixes = setOf(
        "", "e", "a", "ye", "ya", "i", "ı", "u", "ü", "yi", "yı", "yu", "yü", "de", "da", "te", "ta",
        "den", "dan", "ten", "tan", "deki", "daki", "teki", "taki", "nin", "nın", "nun", "nün", "in",
        "ın", "un", "ün", "le", "la", "yle", "yla", "m", "ım", "im",
    )
    private val pieceStems = listOf(
        "şah" to Kind.KING, "sah" to Kind.KING, "vezir" to Kind.QUEEN, "kale" to Kind.ROOK, "fil" to Kind.BISHOP,
        "fiil" to Kind.BISHOP, "at" to Kind.KNIGHT, "piyon" to Kind.PAWN, "piyade" to Kind.PAWN,
    )
    private val captureWords = setOf(
        "al", "alır", "alıyor", "aldı", "alsın", "alıyorum", "yer", "yiyor", "yiyorum", "yedi", "yesin",
        "kırar", "kır", "x",
    )
    private val castleWords = setOf("rok", "rock", "roku", "ruk", "kısarok", "uzunrok")

    /** Ses tanımanın kısa "at" sözü yerine yazabildikleri. */
    private val knightLike = setOf(
        "a", "ad", "adı", "ah", "ak", "ap", "art", "as", "et", "had", "hat", "hatt", "kat", "ot", "sat",
        "yat", "atla", "atlar",
    )

    // Metni parçalama

    /** Türkçe küçük harf: I → ı, İ → i. */
    fun lowercase(text: String): String = buildString {
        for (c in Normalizer.normalize(text, Normalizer.Form.NFC)) {
            append(when (c) { 'I' -> 'ı'; 'İ' -> 'i'; else -> c.lowercaseChar() })
        }
    }

    /** "At f3'e" → ["at", "f", "3"] */
    fun tokens(text: String): List<String> {
        val out = mutableListOf<String>()
        val word = StringBuilder()
        var inSuffix = false
        var afterDigit = false // sözcük bir rakama bitişik başladı: "4te", ama "g1f3" değil
        fun flush(beforeDigit: Boolean = false) {
            val w = word.toString()
            if (w.isNotEmpty() && (!afterDigit || beforeDigit || w !in suffixes)) out += w
            word.clear()
            afterDigit = false
        }
        for (c in lowercase(text.replace("+", " artı "))) {
            when {
                c == '\'' || c == '’' || c == '‘' -> {
                    flush()
                    inSuffix = true
                }
                c.isDigit() -> {
                    // Her rakam ayrı: "24" iki ayrı sıra numarasıdır.
                    flush(beforeDigit = true)
                    out += c.toString()
                    inSuffix = false
                    afterDigit = true
                }
                c.isLetter() -> if (!inSuffix) word.append(c)
                else -> {
                    flush()
                    inSuffix = false
                }
            }
        }
        flush()
        return out
    }

    private fun hasStem(token: String, stem: String) = token.startsWith(stem) && token.substring(stem.length) in suffixes

    private fun distance(a: String, b: String): Int {
        val row = IntArray(b.length + 1) { it }
        for (i in a.indices) {
            var previous = row[0]
            row[0] = i + 1
            for (j in b.indices) {
                val cost = if (a[i] == b[j]) previous else previous + 1
                previous = row[j + 1]
                row[j + 1] = minOf(cost, row[j] + 1, row[j + 1] + 1)
            }
        }
        return row[b.length]
    }

    private fun <T> List<T>.indexOrNull(test: (T) -> Boolean): Int? = indexOfFirst(test).takeIf { it >= 0 }

    /** 0...7 */
    private fun rank(token: String): Int? = rankStems.indexOrNull { stems -> stems.any { hasStem(token, it) } }

    private fun cityFile(token: String): Int? = fileWords.indexOrNull { words -> words.any { hasStem(token, it) } }

    /** Yanlış duyulmuş şehir adı: "fasta" → fatsa. Yalnız tek bir sütuna yakınsa. */
    private fun fuzzyCityFile(token: String): Int? {
        if (token.length < 4) return null
        return fileWords.indices.filter { f ->
            fileWords[f].any { distance(token, it) <= (if (it.length >= 6) 2 else 1) || isSwap(token, it) }
        }.singleOrNull()
    }

    /** Yan yana iki harfi yer değiştirmiş mi? */
    private fun isSwap(a: String, b: String): Boolean {
        if (a.length != b.length) return false
        val diff = a.indices.filter { a[it] != b[it] }
        return diff.size == 2 && diff[1] == diff[0] + 1 && a[diff[0]] == b[diff[1]] && a[diff[1]] == b[diff[0]]
    }

    private fun piece(token: String): Kind? = pieceStems.firstOrNull { hasStem(token, it.first) }?.second

    /** "atfatsa", "atf" gibi kareye yapışmış "at" sözünün sütunu. */
    private fun fileAfterKnight(token: String): Int? = listOf("at", "ad", "hat").firstNotNullOfOrNull { start ->
        val rest = token.removePrefix(start)
        if (rest == token) null else cityFile(rest) ?: letterNames.indexOrNull { rest in it }
    }

    // Hamle parçaları

    fun parse(text: String): Spoken {
        val t = tokens(text)
        var piece: Kind? = null
        val squares = mutableListOf<Square>()
        var fromFile: Int? = null
        var capture = false
        var saysCastle = false
        var uncertain = false
        var soundsLikeKnight = false
        var pieceAfterSquare: Kind? = null
        var i = 0
        while (i < t.size) {
            val token = t[i]
            val nextRank = t.getOrNull(i + 1)?.let(::rank)
            val letter = if (nextRank == null) null else letterNames.indexOrNull { token in it }
            val file = cityFile(token) ?: letter
            if (file != null) {
                if (nextRank != null) {
                    squares += Square(file, nextRank)
                    pieceAfterSquare = null
                    i += 2
                    // "Edirne iki dört": aynı sütunda ikinci kare.
                    val second = t.getOrNull(i)?.takeIf { it != "yedi" }?.let(::rank)
                    if (second != null) {
                        squares += Square(file, second)
                        i++
                    }
                    continue
                }
                fromFile = file
            } else if (token in castleWords) {
                saysCastle = true
            } else if (piece(token) != null) {
                val kind = piece(token)
                if (squares.isEmpty()) {
                    piece = piece ?: kind
                } else if (kind != Kind.KING && kind != Kind.PAWN) {
                    // Sondaki "şah" tehdit bildirir, taş değildir.
                    pieceAfterSquare = pieceAfterSquare ?: kind
                }
            } else if (token in captureWords) {
                capture = true
            } else if (nextRank != null && squares.isEmpty() && fileAfterKnight(token) != null) {
                squares += Square(fileAfterKnight(token)!!, nextRank)
                soundsLikeKnight = true
                i += 2
                continue
            } else {
                val near = if (nextRank == null) null else fuzzyCityFile(token)
                if (near != null) {
                    squares += Square(near, nextRank!!)
                    uncertain = true
                    pieceAfterSquare = null
                    i += 2
                    continue
                }
                if (token in knightLike && squares.isEmpty()) {
                    soundsLikeKnight = true
                    i++
                    continue
                }
                val nearPiece = listOf("kale", "vezir", "piyon").firstOrNull { distance(token, it) == 1 }
                if (nearPiece != null && squares.isEmpty() && piece == null) {
                    piece = piece(nearPiece)
                    uncertain = true
                }
            }
            i++
        }
        val castleShort = when {
            !saysCastle -> null
            t.any { it == "kısa" || it == "küçük" || it == "kısarok" } -> true
            t.any { it == "uzun" || it == "büyük" || it == "uzunrok" } -> false
            else -> null
        }
        return Spoken(
            piece, squares, fromFile, capture, pieceAfterSquare, castleShort, saysCastle, soundsLikeKnight, uncertain,
        )
    }

    fun move(text: String, position: Position): MoveResult {
        val s = parse(text)
        val legal = position.legalMoves
        if (s.saysCastle) {
            val castles = legal.filter {
                position.isCastling(it) && (s.castleShort == null || (it.to.file == 6) == s.castleShort)
            }
            return when (castles.size) {
                0 -> MoveResult.Illegal(s)
                1 -> MoveResult.Legal(castles[0], false)
                else -> MoveResult.Ambiguous(castles)
            }
        }
        val to = s.squares.lastOrNull() ?: return MoveResult.NotAMove
        val from = s.squares.getOrNull(s.squares.size - 2)

        fun matches(kind: Kind?) = legal.filter { m ->
            m.to == to && (from == null || m.from == from) &&
                (s.fromFile == null || m.from.file == s.fromFile) &&
                (kind == null || position[m.from]?.kind == kind) &&
                (!s.capture || position.captured(m) != null) &&
                (m.promotion == null || m.promotion == (s.promotion ?: Kind.QUEEN))
        }
        if (s.piece == null && s.soundsLikeKnight) {
            val knights = matches(Kind.KNIGHT)
            if (knights.size == 1) return MoveResult.Legal(knights[0], true)
            if (knights.isNotEmpty()) return MoveResult.Ambiguous(knights)
        }
        // Taş adı yoksa hamle piyonundur, "Edirne dört" gibi.
        var found = matches(s.piece ?: if (from == null) Kind.PAWN else null)
        var guessed = false
        if (found.isEmpty() && s.piece == null && from == null) {
            found = matches(null)
            guessed = true
        } else if (s.piece == null && from == null && s.fromFile == null) {
            // Kısa "at" sözü duyulmamış olabilir: at da gidebiliyorsa sorulur.
            found = matches(Kind.KNIGHT) + found
        }
        return when (found.size) {
            0 -> MoveResult.Illegal(s)
            1 -> MoveResult.Legal(found[0], s.uncertain || guessed)
            else -> MoveResult.Ambiguous(found)
        }
    }

    /** "Hangi at?" sorusuna verilen yanıtla seçenekleri daraltır. */
    fun narrow(moves: List<Move>, text: String, position: Position): List<Move> {
        val words = tokens(text).toSet()
        val s = parse(text).let {
            val isKnight = it.piece == null && (it.soundsLikeKnight || words.any(knightLike::contains))
            if (isKnight) it.copy(piece = Kind.KNIGHT) else it
        }
        val short = "kısa" in words
        val long = "uzun" in words
        if (s.piece == null && s.squares.isEmpty() && s.fromFile == null && s.castleShort == null && !short && !long) {
            return moves
        }
        return moves.filter { m ->
            (s.piece == null || position[m.from]?.kind == s.piece) &&
                s.squares.all { it == m.from || it == m.to } &&
                (s.fromFile == null || m.from.file == s.fromFile) &&
                (!short || m.to.file == 6) && (!long || m.to.file == 2)
        }
    }

    // Komutlar

    fun command(text: String): Command? {
        val t = tokens(text)
        val words = t.toSet()
        val line = " " + t.joinToString(" ") + " "
        fun has(vararg phrases: String) = phrases.any { " $it" in line }
        val s = parse(text)

        if (s.squares.isNotEmpty() && has("ne var", "kim var", "hangi taş", "ne duruyor", "boş mu", "dolu mu", "kimin")) {
            return Command.SquareInfo(s.squares.first())
        }
        if (s.squares.isNotEmpty() || s.saysCastle) return null

        val level = levelIn(t)
        val side = when {
            has("beyaz") -> SideChoice.WHITE
            has("siyah") -> SideChoice.BLACK
            has("rastgele", "rasgele", "fark etmez", "farketmez") -> SideChoice.RANDOM
            else -> null
        }
        if (has("taş", "nerede", "nerde") && (side == SideChoice.WHITE || side == SideChoice.BLACK)) {
            return Command.Pieces(if (side == SideChoice.WHITE) Side.WHITE else Side.BLACK, kindIn(t))
        }
        val numbers = numbers(text)
        val clock = clock(t, numbers)
        if (has("yeni oyun", "yeniden başla", "baştan başla", "yeni bir oyun") || clock != null ||
            (side != null && (level != null || has("benim", "ben ", "olayım", "oynayayım", "alayım", "istiyorum")))
        ) {
            return Command.NewGame(level, side, clock)
        }
        if (side != null && t.size <= 2) return Command.ChooseSide(side)
        if (level != null) return Command.SetLevel(level)

        if (has("analizden", "analizi kapat", "analizi bitir", "analizi bırak", "oyuna dön", "oyuna geri dön", "oyuna devam")) {
            return Command.Plain.LEAVE_ANALYSIS
        }
        if (has("analiz")) return Command.Plain.ANALYSIS
        if (has("dakikam", "sürem", "süre", "saat", "ne kadar kaldı", "kaç saniye")) return Command.Plain.CLOCK
        if (has("açılış")) return Command.Plain.OPENING
        if (has("başa dön", "başa git", "en başa", "ilk hamleye", "başlangıca")) return Command.Plain.GO_TO_START
        if (has("sona git", "sona dön", "en sona", "son hamleye", "son konuma")) return Command.Plain.GO_TO_END
        if (has("hamleye git", "hamleye dön", "hamleyi göster", "hamleye gel") && numbers.isNotEmpty()) {
            return Command.GoToMove(numbers.first())
        }
        if (has(
                "terk", "pes ", "bitir", "bitsin", "bırak", "sonlandır", "çık", "teslim", "oyunu kapat",
                "oyunu iptal", "oyunu durdur", "vazgeçiyorum", "oynamak istemiyorum",
            )
        ) {
            return Command.Plain.RESIGN
        }
        if (has("geri al")) return Command.Plain.TAKE_BACK
        if (has("ileri", "sonraki")) return Command.Step(maxOf(1, numbers.firstOrNull() ?: 1))
        if (has("geri", "önceki")) return Command.Step(-maxOf(1, numbers.firstOrNull() ?: 1))
        if (has("en iyi", "ipucu", "öner", "ne oynayayım", "ne oynamalıyım")) {
            if (has("tek hamle", "bir hamle")) return Command.BestMoves(1)
            // "En iyi beş hamle"; sayı söylenmezse üç.
            return Command.BestMoves(t.firstNotNullOfOrNull(::rank)?.let { minOf(it + 1, 5) } ?: 3)
        }
        if (has("kim önde", "önde kim", "kim kazanıyor", "önde miyim", "değerlendir", "durum ne")) {
            return Command.Plain.EVALUATE
        }
        if (has("hatalar", "hatam", "yorumla", "incele")) return Command.Plain.REVIEW
        if (has("son beş hamle", "son 5 hamle", "hamleleri", "bütün hamleler")) return Command.Plain.HISTORY
        if (has("son hamle", "ne oynadı")) return Command.Plain.LAST_MOVE
        if (has("sıra kim", "kimin sırası", "sıra bende")) return Command.Plain.WHOSE_TURN
        if (has("nerede", "nerde", "taşlar")) {
            val mine = when {
                has("rakib", "rakip", "senin", "onun") -> false
                t.any { it.endsWith("ım") || it.endsWith("im") || it.endsWith("um") } -> true
                else -> null
            }
            return Command.WhereIs(kindIn(t), mine)
        }
        if (has("tahta", "konum")) return Command.Plain.READ_BOARD
        if (has("yardım", "ne diyebilirim", "komutlar", "neler söyle")) return Command.Plain.HELP
        if (has("tekrar", "bir daha", "yeniden söyle", "anlamadım", "duymadım", "kaçırdım", "efendim")) return Command.Plain.REPEAT_LAST
        if (has("aynı")) return Command.Plain.SAME
        if (words.any { it in noWords }) return Command.Plain.NO
        if (words.any { it in yesWords }) return Command.Plain.YES
        return null
    }

    /** Çoğul ya da ekli söylenmiş taş adı: "atlarım", "kaleler" */
    private fun kindIn(t: List<String>): Kind? = t.firstNotNullOfOrNull { token ->
        pieceStems.firstOrNull { (stem, _) ->
            if (stem == "at") hasStem(token, stem) || token in horseWords else token.startsWith(stem)
        }?.second
    }

    private val horseWords = setOf("atlar", "atlarım", "atları", "atların", "atın")
    private val noWords = setOf("hayır", "yok", "olmaz", "iptal", "vazgeç", "yanlış")
    private val yesWords = setOf("evet", "olur", "tamam", "doğru", "aynen", "oyna", "eminim")

    /** "seviye üç", "üçüncü seviye" → 3 */
    private fun levelIn(t: List<String>): Int? {
        val i = t.indexOrNull { it.startsWith("seviye") } ?: return null
        val after = t.getOrNull(i + 1)?.let(::rank)
        val before = t.getOrNull(i - 1)?.let { rank(it) ?: ordinals.indexOf(it).takeIf { n -> n >= 0 } }
        return (after ?: before)?.plus(1)
    }

    /** "On dakika", "10 dakika artı 5 saniye", "beş artı üç", "süresiz" */
    private fun clock(t: List<String>, numbers: List<Int>): ClockChoice? {
        if (t.any { it.startsWith("süresiz") || it.startsWith("saatsiz") }) return ClockChoice.Untimed
        val hasMinutes = t.any { it.startsWith("dakika") }
        if (!hasMinutes && !("artı" in t && numbers.size >= 2)) return null
        // Seviye sayısı süre değildir: "seviye üç, on dakika"
        val left = numbers.toMutableList()
        val i = t.indexOrNull { it.startsWith("seviye") }
        if (i != null) {
            val level = t.getOrNull(i + 1)?.let(::rank) ?: t.getOrNull(i - 1)?.let(::rank)
            if (level != null) left.remove(level + 1)
        }
        val minutes = left.firstOrNull()?.takeIf { it in 1..180 } ?: return null
        return ClockChoice.Timed(TimeControl(minutes, left.getOrNull(1)?.coerceAtMost(60) ?: 0))
    }

    private val units = mapOf(
        "bir" to 1, "iki" to 2, "üç" to 3, "dört" to 4, "beş" to 5, "altı" to 6, "yedi" to 7, "sekiz" to 8,
        "dokuz" to 9, "birinci" to 1, "ilk" to 1, "ikinci" to 2, "üçüncü" to 3, "dördüncü" to 4, "beşinci" to 5,
        "altıncı" to 6, "yedinci" to 7, "sekizinci" to 8, "dokuzuncu" to 9,
    )
    private val tens = mapOf(
        "on" to 10, "yirmi" to 20, "otuz" to 30, "kırk" to 40, "elli" to 50, "altmış" to 60, "yetmiş" to 70,
        "seksen" to 80, "doksan" to 90, "onuncu" to 10, "yirminci" to 20, "otuzuncu" to 30, "kırkıncı" to 40,
        "ellinci" to 50, "altmışıncı" to 60,
    )
    private val ordinals = listOf(
        "birinci", "ikinci", "üçüncü", "dördüncü", "beşinci", "altıncı", "yedinci", "sekizinci",
    )
    private val numberOrWord = Regex("\\d+|\\p{L}+")

    /** Cümledeki sayılar: "on beş dakika artı 3" → [15, 3] */
    fun numbers(text: String): List<Int> {
        val found = mutableListOf<Int>()
        var openTens = false
        for (word in numberOrWord.findAll(lowercase(text)).map { it.value }) {
            val ten = tens[word]
            val unit = units[word]
            when {
                word[0].isDigit() -> word.toIntOrNull()?.let { found += it }
                ten != null -> found += ten
                unit != null -> if (openTens) found[found.lastIndex] += unit else found += unit
            }
            openTens = ten != null
        }
        return found
    }

    // Dinleme

    /**
     * Bu söz duyulduktan sonra mikrofon kaç saniye sessizlikte kendisi kapansın?
     * Hamle anlaşıldıysa hemen; söz yarımsa ("At Fatsa") kişi bitirsin diye daha geç.
     */
    fun pauseBeforeClosing(text: String, position: Position, isAnswer: Boolean): Double {
        when (val found = move(text, position)) {
            is MoveResult.Legal -> return if (found.uncertain) 0.7 else 0.5
            is MoveResult.Ambiguous -> return 0.7
            else -> Unit
        }
        return when (command(text)) {
            Command.Plain.YES, Command.Plain.NO, Command.Plain.SAME, is Command.ChooseSide -> 0.5
            // Seviye sorusuna "dört", "at mı, piyon mu" sorusuna "piyon" gibi yanıtlar
            null -> if (isAnswer && (numbers(text).isNotEmpty() || parse(text).piece != null)) 0.7 else 2.0
            // "En iyi" ya da "yeni oyun" sözünün devamı gelebilir.
            else -> 1.2
        }
    }

    /**
     * Ses tanımaya önceden bildirilen kalıplar. Başta o an oynanabilecek hamleler: "At Fatsa üç" bütün olarak
     * beklenirse kısa "at" sözü daha az kaçar.
     */
    fun expectedPhrases(position: Position): List<String> {
        val moves = position.legalMoves.map { m ->
            val kind = position[m.from]!!.kind
            kind to when {
                position.isCastling(m) -> if (m.to.file == 6) "kısa rok" else "uzun rok"
                kind == Kind.PAWN -> Phrases.square(m.to)
                else -> "${Phrases.name(kind)} ${Phrases.square(m.to)}"
            }
        }
        val (knights, others) = moves.partition { it.first == Kind.KNIGHT }
        return (knights.map { it.second } + commandPhrases + others.map { it.second }).distinct().take(99)
    }

    private val commandPhrases = listOf(
        "at", "piyon", "evet", "hayır", "tekrar söyle", "son hamle", "geri al", "tahtayı oku",
        "beyaz taşlar", "siyah taşlar", "en iyi üç hamle", "en iyi beş hamle", "kim önde", "ne var",
        "taşlarım nerede", "yeni oyun", "seviye", "beyaz benim", "siyah benim", "rastgele", "analiz",
        "ileri", "geri", "oyuna dön", "hangi açılış", "sürem", "dakika", "hatalarım", "oyunu bitir",
        "alır", "yardım",
    )
}
