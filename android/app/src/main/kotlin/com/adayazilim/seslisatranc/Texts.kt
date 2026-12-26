// Bu dosyayı elle değiştirme: ortak/metinler.py üretir.
package com.adayazilim.seslisatranc

/** Ekranda yazan ve ekran okuyucunun okuduğu uzun metinler. */
object Texts {
    class Section(val title: String, val lines: List<String>)

    const val EMAIL = "adayazilim00@gmail.com"
    const val sourceURL = "https://github.com/ADA3838/Sesli-Satranc"
    const val privacyURL = "https://ada3838.github.io/Sesli-Satranc/gizlilik.html"
    const val termsURL = "https://ada3838.github.io/Sesli-Satranc/kosullar.html"
    const val replayHint = "Sesle ilerle'ye dokununca telefon dinler. Hamleyi tahtanda yap, hazır olunca sıradaki hamle de."
    const val analysisHint = "Puanda artı beyazın, eksi siyahın önde olduğunu gösterir."

    val intro = listOf(
        Section(
            "Sesli Satranç'a hoş geldin",
            listOf(
                "Burada Stockfish'e karşı konuşarak satranç oynarsın.",
                "Telefon hamleni dinler, rakibin hamlesini sesle söyler. İki hamleyi de önündeki satranç tahtasında sen yaparsın.",
                "Tahtan yanında değilse ekrandaki tahtayı da kullanabilirsin.",
            ),
        ),
        Section(
            "Hamleni nasıl söylersin?",
            listOf(
                "Önce taşı, sonra gideceği kareyi söyle: At Fatsa üç.",
                "Piyonda yalnız kare yeter: Edirne dört.",
                "Sütunlar şehir adıyla söylenir: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay.",
            ),
        ),
        Section(
            "Ne zaman konuşursun?",
            listOf(
                "Ekranın başındaki büyük Konuş düğmesine bir kez dokun. Kısa sesi duyunca hamleni söyle, mikrofon kendisi kapanır.",
                "TalkBack açıkken ekranın her yerinde iki parmakla çift dokunmak da mikrofonu açar.",
            ),
        ),
        Section(
            "Mikrofon izni",
            listOf(
                "Devam'a dokununca telefon mikrofon izni soracak. Uygulama hamleni bu izinle duyar.",
                "Mikrofon yalnız sen açınca dinler, uygulama ses kaydı saklamaz.",
                "İzin vermezsen hamleni yazarak oynayabilirsin.",
            ),
        ),
        Section(
            "Hazırsın",
            listOf(
                "Tahtanı hazırla. Başla'ya dokununca uygulama ilk sorusunu soracak.",
                "Takıldığında Konuş'a dokunup yardım de. Bütün sözler Nasıl oynanır ekranında yazılı.",
            ),
        ),
    )

    val help = listOf(
        Section(
            "Konuşmak",
            listOf(
                "Konuş düğmesine bir kez dokun, kısa sesten sonra söyle. Söz anlaşılınca mikrofon kendisi kapanır.",
                "TalkBack açıkken ekranın her yerinde iki parmakla çift dokunabilirsin.",
                "Söz anlaşılmazsa uygulama konuşmaz, kısa bir ses çalar ve titreşir.",
                "Aynı sözleri ekrandaki kutuya da yazabilirsin.",
            ),
        ),
        Section(
            "Hamle",
            listOf(
                "Taş ve kare: At Fatsa üç, Fil Ceyhan dört.",
                "Piyon: Edirne dört.",
                "Taş almak: Kale alır Denizli beş.",
                "Rok: kısa rok, uzun rok.",
                "Uygulama emin olmadığı hamleyi oynamaz, önce sorar. Evet ya da hayır de.",
            ),
        ),
        Section(
            "Sütun adları",
            listOf(
                "A Ankara, B Bolu, C Ceyhan, D Denizli, E Edirne, F Fatsa, G Giresun, H Hatay.",
                "Satırlar birden sekize sayıyla söylenir.",
            ),
        ),
        Section(
            "Oyun",
            listOf(
                "Yeni oyun: yeni oyun, seviye üç, siyah benim, on dakika artı beş saniye.",
                "Seviye birden sekize kadardır, bir en kolayıdır.",
                "Geri almak için: geri al.",
                "Bırakmak için: oyunu bitir.",
                "Uygulama kapanırsa oyun saklanır, bir sonraki açılışta devam etmek isteyip istemediğin sorulur.",
            ),
        ),
        Section(
            "Oyunlarım",
            listOf(
                "Yeni oyun ekranında Biten oyunu kaydet seçiliyse oyun bitince Oyunlarım'a eklenir. Sesle başlatılan oyunda son seçimin geçerlidir.",
                "Oyunlar Oyun 1, Oyun 2 diye sıralanır. Birini açınca Tüm hamleleri dinle oyunu baştan sona okur, Sıradaki hamle her dokunuşta bir hamle okur: önce beyazın, sonra siyahın hamlesi. Oyunu orada silebilirsin.",
                "Sesle ilerle'ye dokununca ellerin tahtada kalır: hamleyi yap, hazır olunca sıradaki hamle de. Uygulama süre sınırı olmadan bekler. Önceki hamle ve tekrar da diyebilirsin.",
                "Analiz et, aynı şekilde ilerlerken her hamlenin puanını ve senin yanlışlarını, daha iyi hamleyle birlikte söyler. Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
            ),
        ),
        Section(
            "Tahtayı sormak",
            listOf(
                "Tahtayı oku, beyaz taşlar, siyah taşlar.",
                "Bolu dörtte ne var? Atlarım nerede?",
                "Son hamle, tekrar söyle, sıra kimde?",
                "Ne kadar sürem kaldı?",
            ),
        ),
        Section(
            "Öğrenmek",
            listOf(
                "En iyi üç hamle, en iyi beş hamle.",
                "Kim önde? Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
                "Hangi açılış?",
                "Oyundan sonra: hatalarım.",
            ),
        ),
        Section(
            "Analiz",
            listOf(
                "Analiz de; sonra geri, ileri, başa dön ya da on ikinci hamleye git de.",
                "Analizde iki taraf için de hamle söyleyebilirsin.",
                "Çıkmak için: oyuna dön.",
            ),
        ),
        Section(
            "Sorun olursa",
            listOf(
                "Hamlelerin anlaşılmıyorsa kısa sesi bekleyip konuş ve telefonu ağzına yaklaştır.",
                "Telefonunda çevrimdışı Türkçe ses tanıma yoksa dinleme için internet gerekir.",
                "Mikrofon izni kapalıysa Ayarlar ekranından telefonun izin sayfasını açabilirsin.",
            ),
        ),
    )

    val privacy = listOf(
        Section(
            "Kısaca",
            listOf(
                "Sesli Satranç'ta üyelik, reklam ve izleme yoktur. Geliştirici Ada Yazılım senden veri toplamaz.",
            ),
        ),
        Section(
            "Sesin",
            listOf(
                "Mikrofon yalnız sen açınca dinler ve kendisi kapanır. Oyunlarım'da Sesle ilerle'ye dokunursan sen durdurana, oyun bitene ya da ekrandan çıkana kadar dinler. Uygulama ses kaydı saklamaz.",
                "Sözünü yazıya telefonunun ses tanıma hizmeti çevirir. Bu işlem telefonda yapılamıyorsa ses telefonundaki hizmetin sahibine, çoğu telefonda Google'a, gider ve onun gizlilik koşulları geçerli olur.",
                "Ada Yazılım sesine ve söylediklerine erişemez.",
            ),
        ),
        Section(
            "Oyunun ve ayarların",
            listOf(
                "Yarım kalan oyunun, kaydettiğin oyunlar ve seçtiğin ayarlar yalnız telefonunda durur. Uygulamayı silince onlar da silinir.",
            ),
        ),
        Section(
            "Abonelik",
            listOf(
                "Ödemeyi Google Play alır. Ada Yazılım kart bilgini görmez; uygulama yalnız aboneliğin açık olup olmadığını öğrenir.",
            ),
        ),
        Section(
            "Bize yazarsan",
            listOf(
                "Gönderdiğin e-posta adresini ve yazdıklarını yalnız sana yanıt vermek için kullanırız. Silinmesini istediğinde sileriz.",
            ),
        ),
        Section(
            "Hakların",
            listOf(
                "Kişisel verilerinle ilgili sorularını ve isteklerini adayazilim00@gmail.com adresine yazabilirsin.",
            ),
        ),
    )

    val terms = listOf(
        Section(
            "Neler açılır",
            listOf(
                "Abonelikle yeni oyun başlatırsın: sekiz seviye, süreli oyun, en iyi hamleler, puan, hatalarım ve analiz.",
            ),
        ),
        Section(
            "Deneme ve ücret",
            listOf(
                "Yeni abonelere ilk ay ücretsizdir. Deneme bitmeden iptal etmezsen abonelik ücretli olarak sürer ve her ay kendiliğinden yenilenir.",
                "Güncel fiyatı onaylamadan önce abonelik ekranında ve Google Play onay ekranında görürsün.",
            ),
        ),
        Section(
            "İptal",
            listOf(
                "Aboneliği Google Play'de, Ödemeler ve abonelikler altındaki Abonelikler bölümünden iptal edebilirsin.",
                "İptal edince başlamış dönemin sonuna kadar oynamaya devam edersin.",
            ),
        ),
        Section(
            "Abonelik bitince",
            listOf(
                "Yeni oyun başlatamazsın, ama sürmekte olan oyununu bitirebilirsin.",
            ),
        ),
        Section(
            "Lisans",
            listOf(
                "Uygulamanın kodu GPLv3 ile sunulur. Bu koşullar o lisansın sana verdiği hakları sınırlamaz.",
            ),
        ),
    )

    val about = listOf(
        Section(
            "Sesli Satranç",
            listOf(
                "Görme engelli oyuncuların Stockfish'e karşı konuşarak oynayabildiği satranç uygulaması.",
                "Geliştirici: Ada Yazılım.",
            ),
        ),
        Section(
            "Özgür yazılım",
            listOf(
                "Rakibin Stockfish, GNU Genel Kamu Lisansı sürüm 3 (GPLv3) ile dağıtılan özgür bir satranç programıdır. Stockfish'i geliştirenler bu uygulamayı yapmadı ve onaylamadı.",
                "Sesli Satranç'ın kaynak kodu da aynı lisansla sunulur. Kodu inceleyebilir, değiştirebilir ve paylaşabilirsin.",
                "Yasaların izin verdiği ölçüde hiçbir garanti verilmez. Lisansın tamamı aşağıda.",
            ),
        ),
        Section(
            "Kullanılan diğer çalışmalar",
            listOf(
                "Açılış adları: lichess-org/chess-openings, CC0.",
                "Uygulama dili: Kotlin, Apache 2.0 lisansı.",
            ),
        ),
    )
}
