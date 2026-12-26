package satranc

/** Hamleden sonra gelen bir bilginin nasıl verileceği. */
enum class Delivery(val title: String) {
    OFF("Kapalı"), TEXT("Yalnız yazı"), VOICE("Yalnız ses"), BOTH("Yazı ve ses");

    val isShown get() = this == TEXT || this == BOTH
    val isSpoken get() = this == VOICE || this == BOTH
}

/** Yeni oyun ekranında seçilen, her hamleden sonra uygulanan ayarlar. */
data class Preferences(
    val score: Delivery = Delivery.OFF,
    val bestMoves: Delivery = Delivery.OFF,
    /** En iyi kaç hamle: 3 ya da 5 */
    val bestCount: Int = 3,
    val opening: Delivery = Delivery.BOTH,
    /** Açıksa hamle oynanmadan önce "doğru mu?" diye sorulur. */
    val confirmsMoves: Boolean = false,
)

/** Başlayan oyunun seçimleri; ekran bir sonraki oyunda bunları hazır getirir. clock null: süresiz. */
data class GameChoice(val side: SideChoice, val level: Int, val clock: TimeControl?)
