// Bu dosyayı elle değiştirme: ortak/metinler.py üretir.

/// Ekranda yazan ve ekran okuyucunun okuduğu uzun metinler.
enum Texts {
  struct Section: Identifiable {
    let title: String
    let lines: [String]
    var id: String { title }
  }

  static let email = "adayazilim00@gmail.com"
  static let sourceURL = "https://github.com/ADA3838/Sesli-Satranc"
  static let privacyURL = "https://ada3838.github.io/Sesli-Satranc/gizlilik.html"
  static let termsURL = "https://ada3838.github.io/Sesli-Satranc/kosullar.html"
  static let replayHint = "Sesle ilerle'ye dokununca telefon dinler. Hamleyi tahtanda yap, hazır olunca sıradaki hamle de."
  static let analysisHint = "Puanda artı beyazın, eksi siyahın önde olduğunu gösterir."

  static let intro = [
    Section(
      title: "Sesli Satranç'a hoş geldin",
      lines: [
        "Burada Stockfish'e karşı konuşarak satranç oynarsın.",
        "Telefon hamleni dinler, rakibin hamlesini sesle söyler. İki hamleyi de önündeki satranç tahtasında sen yaparsın.",
        "Tahtan yanında değilse ekrandaki tahtayı da kullanabilirsin.",
      ]),
    Section(
      title: "Hamleni nasıl söylersin?",
      lines: [
        "Önce taşı, sonra gideceği kareyi söyle: At Fatsa üç.",
        "Piyonda yalnız kare yeter: Edirne dört.",
        "Sütunlar şehir adıyla söylenir: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay.",
      ]),
    Section(
      title: "Ne zaman konuşursun?",
      lines: [
        "Ekranın başındaki büyük Konuş düğmesine bir kez dokun. Kısa sesi duyunca hamleni söyle, mikrofon kendisi kapanır.",
        "VoiceOver açıkken ekranın her yerinde iki parmakla çift dokunmak da mikrofonu açar.",
      ]),
    Section(
      title: "Mikrofon izni",
      lines: [
        "Devam'a dokununca telefon önce konuşma tanıma, sonra mikrofon izni soracak. Uygulama hamleni bu iki izinle duyar.",
        "Mikrofon yalnız sen açınca dinler, uygulama ses kaydı saklamaz.",
        "İzin vermezsen hamleni yazarak oynayabilirsin.",
      ]),
    Section(
      title: "Hazırsın",
      lines: [
        "Tahtanı hazırla. Başla'ya dokununca uygulama ilk sorusunu soracak.",
        "Takıldığında Konuş'a dokunup yardım de. Bütün sözler Nasıl oynanır ekranında yazılı.",
      ]),
  ]

  static let help = [
    Section(
      title: "Konuşmak",
      lines: [
        "Konuş düğmesine bir kez dokun, kısa sesten sonra söyle. Söz anlaşılınca mikrofon kendisi kapanır.",
        "VoiceOver açıkken ekranın her yerinde iki parmakla çift dokunabilirsin.",
        "Söz anlaşılmazsa uygulama konuşmaz, kısa bir ses çalar ve titreşir.",
        "Aynı sözleri ekrandaki kutuya da yazabilirsin.",
      ]),
    Section(
      title: "Hamle",
      lines: [
        "Taş ve kare: At Fatsa üç, Fil Ceyhan dört.",
        "Piyon: Edirne dört.",
        "Taş almak: Kale alır Denizli beş.",
        "Rok: kısa rok, uzun rok.",
        "Uygulama emin olmadığı hamleyi oynamaz, önce sorar. Evet ya da hayır de.",
      ]),
    Section(
      title: "Sütun adları",
      lines: [
        "A Ankara, B Bolu, C Ceyhan, D Denizli, E Edirne, F Fatsa, G Giresun, H Hatay.",
        "Satırlar birden sekize sayıyla söylenir.",
      ]),
    Section(
      title: "Oyun",
      lines: [
        "Yeni oyun: yeni oyun, seviye üç, siyah benim, on dakika artı beş saniye.",
        "Seviye birden sekize kadardır, bir en kolayıdır.",
        "Geri almak için: geri al.",
        "Bırakmak için: oyunu bitir.",
        "Uygulama kapanırsa oyun saklanır, bir sonraki açılışta devam etmek isteyip istemediğin sorulur.",
      ]),
    Section(
      title: "Oyunlarım",
      lines: [
        "Yeni oyun ekranında Biten oyunu kaydet seçiliyse oyun bitince Oyunlarım'a eklenir. Sesle başlatılan oyunda son seçimin geçerlidir.",
        "Oyunlar Oyun 1, Oyun 2 diye sıralanır. Birini açınca Tüm hamleleri dinle oyunu baştan sona okur, Sıradaki hamle her dokunuşta bir hamle okur: önce beyazın, sonra siyahın hamlesi. Oyunu orada silebilirsin.",
        "Sesle ilerle'ye dokununca ellerin tahtada kalır: hamleyi yap, hazır olunca sıradaki hamle de. Uygulama süre sınırı olmadan bekler. Önceki hamle ve tekrar da diyebilirsin.",
        "Analiz et, aynı şekilde ilerlerken her hamlenin puanını ve senin yanlışlarını, daha iyi hamleyle birlikte söyler. Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
      ]),
    Section(
      title: "Tahtayı sormak",
      lines: [
        "Tahtayı oku, beyaz taşlar, siyah taşlar.",
        "Bolu dörtte ne var? Atlarım nerede?",
        "Son hamle, tekrar söyle, sıra kimde?",
        "Ne kadar sürem kaldı?",
      ]),
    Section(
      title: "Öğrenmek",
      lines: [
        "En iyi üç hamle, en iyi beş hamle.",
        "Kim önde? Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.",
        "Hangi açılış?",
        "Oyundan sonra: hatalarım.",
      ]),
    Section(
      title: "Analiz",
      lines: [
        "Analiz de; sonra geri, ileri, başa dön ya da on ikinci hamleye git de.",
        "Analizde iki taraf için de hamle söyleyebilirsin.",
        "Çıkmak için: oyuna dön.",
      ]),
    Section(
      title: "Sorun olursa",
      lines: [
        "Hamlelerin anlaşılmıyorsa kısa sesi bekleyip konuş ve telefonu ağzına yaklaştır.",
        "Telefonunda çevrimdışı Türkçe ses tanıma yoksa dinleme için internet gerekir.",
        "Mikrofon izni kapalıysa Ayarlar ekranından telefonun izin sayfasını açabilirsin.",
      ]),
  ]

  static let privacy = [
    Section(
      title: "Kısaca",
      lines: [
        "Sesli Satranç'ta üyelik, reklam ve izleme yoktur. Geliştirici Ada Yazılım senden veri toplamaz.",
      ]),
    Section(
      title: "Sesin",
      lines: [
        "Mikrofon yalnız sen açınca dinler ve kendisi kapanır. Oyunlarım'da Sesle ilerle'ye dokunursan sen durdurana, oyun bitene ya da ekrandan çıkana kadar dinler. Uygulama ses kaydı saklamaz.",
        "Sözünü yazıya telefonunun ses tanıma hizmeti çevirir. Bu işlem telefonda yapılamıyorsa ses Apple'a gider ve onun gizlilik koşulları geçerli olur.",
        "Ada Yazılım sesine ve söylediklerine erişemez.",
      ]),
    Section(
      title: "Oyunun ve ayarların",
      lines: [
        "Yarım kalan oyunun, kaydettiğin oyunlar ve seçtiğin ayarlar yalnız telefonunda durur. Uygulamayı silince onlar da silinir.",
      ]),
    Section(
      title: "Abonelik",
      lines: [
        "Ödemeyi Apple alır. Ada Yazılım kart bilgini görmez; uygulama yalnız aboneliğin açık olup olmadığını öğrenir.",
      ]),
    Section(
      title: "Bize yazarsan",
      lines: [
        "Gönderdiğin e-posta adresini ve yazdıklarını yalnız sana yanıt vermek için kullanırız. Silinmesini istediğinde sileriz.",
      ]),
    Section(
      title: "Hakların",
      lines: [
        "Kişisel verilerinle ilgili sorularını ve isteklerini adayazilim00@gmail.com adresine yazabilirsin.",
      ]),
  ]

  static let terms = [
    Section(
      title: "Neler açılır",
      lines: [
        "Abonelikle yeni oyun başlatırsın: sekiz seviye, süreli oyun, en iyi hamleler, puan, hatalarım ve analiz.",
      ]),
    Section(
      title: "Deneme ve ücret",
      lines: [
        "Yeni abonelere ilk ay ücretsizdir. Deneme bitmeden iptal etmezsen abonelik ücretli olarak sürer ve her ay kendiliğinden yenilenir.",
        "Güncel fiyatı onaylamadan önce abonelik ekranında ve Apple onay ekranında görürsün.",
      ]),
    Section(
      title: "İptal",
      lines: [
        "Aboneliği iPhone'unun Ayarlar uygulamasında, en üstteki adına dokunup Abonelikler bölümünden iptal edebilirsin. Yenilenmesini istemiyorsan dönem bitmeden en az 24 saat önce iptal et.",
        "İptal edince başlamış dönemin sonuna kadar oynamaya devam edersin.",
      ]),
    Section(
      title: "Abonelik bitince",
      lines: [
        "Yeni oyun başlatamazsın, ama sürmekte olan oyununu bitirebilirsin.",
      ]),
    Section(
      title: "Lisans",
      lines: [
        "Uygulamanın kodu GPLv3 ile sunulur. Bu koşullar o lisansın sana verdiği hakları sınırlamaz.",
      ]),
  ]

  static let about = [
    Section(
      title: "Sesli Satranç",
      lines: [
        "Görme engelli oyuncuların Stockfish'e karşı konuşarak oynayabildiği satranç uygulaması.",
        "Geliştirici: Ada Yazılım.",
      ]),
    Section(
      title: "Özgür yazılım",
      lines: [
        "Rakibin Stockfish, GNU Genel Kamu Lisansı sürüm 3 (GPLv3) ile dağıtılan özgür bir satranç programıdır. Stockfish'i geliştirenler bu uygulamayı yapmadı ve onaylamadı.",
        "Sesli Satranç'ın kaynak kodu da aynı lisansla sunulur. Kodu inceleyebilir, değiştirebilir ve paylaşabilirsin.",
        "Yasaların izin verdiği ölçüde hiçbir garanti verilmez. Lisansın tamamı aşağıda.",
      ]),
    Section(
      title: "Kullanılan diğer çalışmalar",
      lines: [
        "Açılış adları: lichess-org/chess-openings, CC0.",
        "Stockfish'i uygulamaya bağlayan chesskit-engine: ChessKit, MIT lisansı.",
      ]),
  ]
}
