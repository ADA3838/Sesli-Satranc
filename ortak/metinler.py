#!/usr/bin/env python3
"""Tanıtım, yardım, gizlilik ve hakkında metinleri. iPhone ve Android aynı sözleri kullansın diye tek yerden
üretilir: python3 -I ortak/metinler.py

{okuyucu}: VoiceOver ya da TalkBack. {tanima}: ses tanımayı yapan şirket. {magaza}: aboneliği yürüten mağaza.
"""
from pathlib import Path

KOK = Path(__file__).resolve().parent.parent
EPOSTA = "adayazilim00@gmail.com"

INTRO = [
    ("Sesli Satranç'a hoş geldin", [
        "Burada Stockfish'e karşı konuşarak satranç oynarsın.",
        "Telefon hamleni dinler, rakibin hamlesini sesle söyler. İki hamleyi de önündeki satranç tahtasında sen yaparsın.",
        "Tahtan yanında değilse ekrandaki tahtayı da kullanabilirsin.",
    ]),
    ("Hamleni nasıl söylersin?", [
        "Önce taşı, sonra gideceği kareyi söyle: At Fatsa üç.",
        "Piyonda yalnız kare yeter: Edirne dört.",
        "Sütunlar şehir adıyla söylenir: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay.",
    ]),
    ("Ne zaman konuşursun?", [
        "Ekranın başındaki büyük Konuş düğmesine bir kez dokun. Kısa sesi duyunca hamleni söyle, mikrofon kendisi kapanır.",
        "{okuyucu} açıkken ekranın her yerinde iki parmakla çift dokunmak da mikrofonu açar.",
    ]),
    ("Mikrofon izni", [
        "{izin}",
        "Mikrofon yalnız sen açınca dinler, uygulama ses kaydı saklamaz.",
        "İzin vermezsen hamleni yazarak oynayabilirsin.",
    ]),
    ("Hazırsın", [
        "Tahtanı hazırla. Başla'ya dokununca uygulama ilk sorusunu soracak.",
        "Takıldığında Konuş'a dokunup yardım de. Bütün sözler Nasıl oynanır ekranında yazılı.",
    ]),
]

HELP = [
    ("Konuşmak", [
        "Konuş düğmesine bir kez dokun, kısa sesten sonra söyle. Söz anlaşılınca mikrofon kendisi kapanır.",
        "{okuyucu} açıkken ekranın her yerinde iki parmakla çift dokunabilirsin.",
        "Söz anlaşılmazsa uygulama konuşmaz, kısa bir ses çalar ve titreşir.",
        "Aynı sözleri ekrandaki kutuya da yazabilirsin.",
    ]),
    ("Hamle", [
        "Taş ve kare: At Fatsa üç, Fil Ceyhan dört.",
        "Piyon: Edirne dört.",
        "Taş almak: Kale alır Denizli beş.",
        "Rok: kısa rok, uzun rok.",
        "Uygulama emin olmadığı hamleyi oynamaz, önce sorar. Evet ya da hayır de.",
    ]),
    ("Sütun adları", [
        "A Ankara, B Bolu, C Ceyhan, D Denizli, E Edirne, F Fatsa, G Giresun, H Hatay.",
        "Satırlar birden sekize sayıyla söylenir.",
    ]),
    ("Oyun", [
        "Yeni oyun: yeni oyun, seviye üç, siyah benim, on dakika artı beş saniye.",
        "Seviye birden sekize kadardır, bir en kolayıdır.",
        "Geri almak için: geri al.",
        "Bırakmak için: oyunu bitir.",
        "Uygulama kapanırsa oyun saklanır, bir sonraki açılışta devam etmek isteyip istemediğin sorulur.",
    ]),
    ("Oyunlarım", [
        "Yeni oyun ekranında Biten oyunu kaydet seçiliyse oyun bitince Oyunlarım'a eklenir. Sesle başlatılan oyunda son seçimin geçerlidir.",
        "Oyunlar Oyun 1, Oyun 2 diye sıralanır. Birini açınca Tüm hamleleri dinle oyunu baştan sona okur, Sıradaki hamle her dokunuşta bir hamle okur: önce beyazın, sonra siyahın hamlesi. Oyunu orada silebilirsin.",
        "Sesle ilerle'ye dokununca ellerin tahtada kalır: hamleyi yap, hazır olunca sıradaki hamle de. Uygulama süre sınırı olmadan bekler. Önceki hamle ve tekrar da diyebilirsin.",
        "Analiz et, aynı şekilde ilerlerken her hamlenin puanını ve senin yanlışlarını, daha iyi hamleyle birlikte söyler. Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
    ]),
    ("Tahtayı sormak", [
        "Tahtayı oku, beyaz taşlar, siyah taşlar.",
        "Bolu dörtte ne var? Atlarım nerede?",
        "Son hamle, tekrar söyle, sıra kimde?",
        "Ne kadar sürem kaldı?",
    ]),
    ("Öğrenmek", [
        "En iyi üç hamle, en iyi beş hamle.",
        "Kim önde? Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
        "Hangi açılış?",
        "Oyundan sonra: hatalarım.",
    ]),
    ("Analiz", [
        "Analiz de; sonra geri, ileri, başa dön ya da on ikinci hamleye git de.",
        "Analizde iki taraf için de hamle söyleyebilirsin.",
        "Çıkmak için: oyuna dön.",
    ]),
    ("Sorun olursa", [
        "Hamlelerin anlaşılmıyorsa kısa sesi bekleyip konuş ve telefonu ağzına yaklaştır.",
        "Telefonunda çevrimdışı Türkçe ses tanıma yoksa dinleme için internet gerekir.",
        "Mikrofon izni kapalıysa Ayarlar ekranından telefonun izin sayfasını açabilirsin.",
    ]),
]

PRIVACY = [
    ("Kısaca", [
        "Sesli Satranç'ta üyelik, reklam ve izleme yoktur. Geliştirici Ada Yazılım senden veri toplamaz.",
    ]),
    ("Sesin", [
        "Mikrofon yalnız sen açınca dinler ve kendisi kapanır. Oyunlarım'da Sesle ilerle'ye dokunursan sen durdurana, oyun bitene ya da ekrandan çıkana kadar dinler. Uygulama ses kaydı saklamaz.",
        "Sözünü yazıya telefonunun ses tanıma hizmeti çevirir. Bu işlem telefonda yapılamıyorsa ses {tanima} gider ve onun gizlilik koşulları geçerli olur.",
        "Ada Yazılım sesine ve söylediklerine erişemez.",
    ]),
    ("Oyunun ve ayarların", [
        "Yarım kalan oyunun, kaydettiğin oyunlar ve seçtiğin ayarlar yalnız telefonunda durur. Uygulamayı silince onlar da silinir.",
    ]),
    ("Abonelik", [
        "Ödemeyi {magaza} alır. Ada Yazılım kart bilgini görmez; uygulama yalnız aboneliğin açık olup olmadığını öğrenir.",
    ]),
    ("Bize yazarsan", [
        "Gönderdiğin e-posta adresini ve yazdıklarını yalnız sana yanıt vermek için kullanırız. Silinmesini istediğinde sileriz.",
    ]),
    ("Hakların", [
        "Kişisel verilerinle ilgili sorularını ve isteklerini " + EPOSTA + " adresine yazabilirsin.",
    ]),
]

TERMS = [
    ("Neler açılır", [
        "Abonelikle yeni oyun başlatırsın: sekiz seviye, süreli oyun, en iyi hamleler, puan, hatalarım ve analiz.",
    ]),
    ("Deneme ve ücret", [
        "Yeni abonelere ilk ay ücretsizdir. Deneme bitmeden iptal etmezsen abonelik ücretli olarak sürer ve her ay kendiliğinden yenilenir.",
        "Güncel fiyatı onaylamadan önce abonelik ekranında ve {magaza} onay ekranında görürsün.",
    ]),
    ("İptal", [
        "{iptal}",
        "İptal edince başlamış dönemin sonuna kadar oynamaya devam edersin.",
    ]),
    ("Abonelik bitince", [
        "Yeni oyun başlatamazsın, ama sürmekte olan oyununu bitirebilirsin.",
    ]),
    ("Lisans", [
        "Uygulamanın kodu GPLv3 ile sunulur. Bu koşullar o lisansın sana verdiği hakları sınırlamaz.",
    ]),
]

ABOUT = [
    ("Sesli Satranç", [
        "Görme engelli oyuncuların Stockfish'e karşı konuşarak oynayabildiği satranç uygulaması.",
        "Geliştirici: Ada Yazılım.",
    ]),
    ("Özgür yazılım", [
        "Rakibin Stockfish, GNU Genel Kamu Lisansı sürüm 3 (GPLv3) ile dağıtılan özgür bir satranç programıdır. Stockfish'i geliştirenler bu uygulamayı yapmadı ve onaylamadı.",
        "Sesli Satranç'ın kaynak kodu da aynı lisansla sunulur. Kodu inceleyebilir, değiştirebilir ve paylaşabilirsin.",
        "Yasaların izin verdiği ölçüde hiçbir garanti verilmez. Lisansın tamamı aşağıda.",
    ]),
    ("Kullanılan diğer çalışmalar", [
        "Açılış adları: lichess-org/chess-openings, CC0.",
        "{ek}",
    ]),
]

WEB = {"okuyucu": "VoiceOver ya da TalkBack", "tanima": "bu hizmeti veren şirkete, iPhone'da Apple'a, çoğu Android telefonda Google'a,",
       "magaza": "uygulamayı indirdiğin mağaza (App Store ya da Google Play)",
       "iptal": "Aboneliği iPhone'da Ayarlar uygulamasında adına dokunup Abonelikler bölümünden, Android'de Google Play'in Abonelikler bölümünden iptal edebilirsin."}
TARIH = "26 Aralık 2026"

UST = "Bu dosyayı elle değiştirme: ortak/metinler.py üretir."

def q(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

def coz(s, degerler):
    for k, v in degerler.items():
        s = s.replace("{" + k + "}", v)
    assert "{" not in s, s
    return s

IOS = {"okuyucu": "VoiceOver", "tanima": "Apple'a", "magaza": "Apple",
       "izin": "Devam'a dokununca telefon önce konuşma tanıma, sonra mikrofon izni soracak. Uygulama hamleni bu iki izinle duyar.",
       "iptal": "Aboneliği iPhone'unun Ayarlar uygulamasında, en üstteki adına dokunup Abonelikler bölümünden iptal edebilirsin. Yenilenmesini istemiyorsan dönem bitmeden en az 24 saat önce iptal et.",
       "ek": "Stockfish'i uygulamaya bağlayan chesskit-engine: ChessKit, MIT lisansı."}
ANDROID = {"okuyucu": "TalkBack", "tanima": "telefonundaki hizmetin sahibine, çoğu telefonda Google'a,", "magaza": "Google Play",
           "izin": "Devam'a dokununca telefon mikrofon izni soracak. Uygulama hamleni bu izinle duyar.",
           "iptal": "Aboneliği Google Play'de, Ödemeler ve abonelikler altındaki Abonelikler bölümünden iptal edebilirsin.",
           "ek": "Uygulama dili: Kotlin, Apache 2.0 lisansı."}

SITE = "https://ada3838.github.io/Sesli-Satranc/"  # depo herkese açılınca GitHub Pages'in main dalındaki docs klasöründen
KISA = {
    "sourceURL": "https://github.com/ADA3838/Sesli-Satranc",
    "privacyURL": SITE + "gizlilik.html",
    "termsURL": SITE + "kosullar.html",
    "replayHint": "Sesle ilerle'ye dokununca telefon dinler. Hamleyi tahtanda yap, hazır olunca sıradaki hamle de.",
    "analysisHint": "Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
}

def swift():
    o = [f"// {UST}", "", "/// Ekranda yazan ve ekran okuyucunun okuduğu uzun metinler.", "enum Texts {",
         "  struct Section: Identifiable {", "    let title: String", "    let lines: [String]", "    var id: String { title }", "  }", "",
         f"  static let email = {q(EPOSTA)}"]
    o += [f"  static let {ad} = {q(m)}" for ad, m in KISA.items()]
    for ad, b in (("intro", INTRO), ("help", HELP), ("privacy", PRIVACY), ("terms", TERMS), ("about", ABOUT)):
        o += ["", f"  static let {ad} = ["]
        for t, ls in b:
            o += ["    Section(", f"      title: {q(coz(t, IOS))},", "      lines: ["]
            o += [f"        {q(coz(l, IOS))}," for l in ls] + ["      ]),"]
        o += ["  ]"]
    return "\n".join(o + ["}", ""])

def kotlin():
    o = [f"// {UST}", "package com.adayazilim.seslisatranc", "", "/** Ekranda yazan ve ekran okuyucunun okuduğu uzun metinler. */", "object Texts {",
         "    class Section(val title: String, val lines: List<String>)", "", f"    const val EMAIL = {q(EPOSTA)}"]
    o += [f"    const val {ad} = {q(m)}" for ad, m in KISA.items()]
    for ad, b in (("intro", INTRO), ("help", HELP), ("privacy", PRIVACY), ("terms", TERMS), ("about", ABOUT)):
        o += ["", f"    val {ad} = listOf("]
        for t, ls in b:
            o += ["        Section(", f"            {q(coz(t, ANDROID))},", "            listOf("]
            o += [f"                {q(coz(l, ANDROID))}," for l in ls] + ["            ),", "        ),"]
        o += ["    )"]
    return "\n".join(o + ["}", ""])

def sayfa(baslik, bolumler, ek=""):
    from html import escape as h
    govde = "".join(f"<h2>{h(t)}</h2>\n" + "".join(f"<p>{h(coz(l, WEB))}</p>\n" for l in ls) for t, ls in bolumler)
    return f"""<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{h(baslik)} - Sesli Satranç</title>
<style>
:root {{ color-scheme: light dark; }}
body {{ font: 1.125rem/1.6 system-ui, sans-serif; max-width: 42rem; margin: 0 auto; padding: 1.5rem 1rem 4rem; }}
h1 {{ line-height: 1.2; }} h2 {{ margin-top: 2rem; }}
</style>
</head>
<body>
<main>
<h1>{h(baslik)}</h1>
{govde}{ek}</main>
</body>
</html>
"""

def web():
    tarih = f"<p>Geliştirici: Ada Yazılım. Son değişiklik: {TARIH}.</p>\n"
    destek = [
        ("Yardım", ["Uygulamada takıldığında Konuş'a dokunup yardım de ya da Nasıl oynanır ekranını aç.",
                    f"Sorunu ya da önerini {EPOSTA} adresine yazabilirsin. Telefonunun modelini ve ne söylediğini de yaz."]),
    ]
    bag = ('<p><a href="gizlilik.html">Gizlilik</a></p>\n<p><a href="kosullar.html">Abonelik koşulları</a></p>\n')
    return {
        "index.html": sayfa("Sesli Satranç", [("Nedir?", ["Görme engelli oyuncuların Stockfish'e karşı konuşarak oynayabildiği satranç uygulaması. iPhone ve Android için."])] + destek, bag),
        "gizlilik.html": sayfa("Gizlilik", PRIVACY, tarih),
        "kosullar.html": sayfa("Abonelik koşulları", TERMS, tarih),
    }

if __name__ == "__main__":
    (KOK / "docs").mkdir(exist_ok=True)
    for ad, metin in web().items():
        (KOK / "docs" / ad).write_text(metin, encoding="utf-8")
    (KOK / "iphone/SesliSatranc/Texts.swift").write_text(swift(), encoding="utf-8")
    (KOK / "android/app/src/main/kotlin/com/adayazilim/seslisatranc/Texts.kt").write_text(kotlin(), encoding="utf-8")
