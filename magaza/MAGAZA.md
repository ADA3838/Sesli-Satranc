# Sesli Satranç: mağaza hazırlığı (taslak)

Hiçbiri mağazaya girilmedi. Uygulama kimliği iki mağazada da `com.adayazilim.seslisatranc`, ilk sürüm 1.0.
Kimlik yayından sonra değişmez.

## App Store

**Ad (30):** Sesli Satranç

**Alt başlık (30):** Konuşarak satranç oyna

**Tanıtım metni (170):** Hamleni söyle, rakibin hamlesini dinle. Stockfish'e karşı kendi tahtanda, ekrana bakmadan satranç oyna.

**Anahtar sözcükler (100):** satranç,sesli,görme engelli,erişilebilir,voiceover,stockfish,kör,konuşarak,oyun,chess,analiz

**Kategori:** Oyunlar, Masa oyunları (ikinci: Strateji)

**Destek adresi:** https://ada3838.github.io/Sesli-Satranc/

**Telif:** 2026 Ada Yazılım

**Açıklama:** aşağıdaki ortak açıklama; {okuyucu} yerine VoiceOver, {mağaza} yerine Apple

**İnceleme notu (App Review, İngilizce):**
> Sesli Satranç is a voice-controlled chess app in Turkish for blind players. No account is needed. After the introduction, start the free trial, then tap "Konuş" and say "beyaz", then "bir", then "Edirne dört" (pawn to e4). The same words can be typed in the text field instead of spoken. The microphone opens only when the user taps the button or uses the VoiceOver magic tap. The chess engine is Stockfish, licensed under GPLv3; the app's source code is available at https://github.com/ADA3838/Sesli-Satranc.

## Google Play

**Ad (30):** Sesli Satranç

**Kısa açıklama (80):** Hamleni söyle, yanıtı dinle: görme engelli oyuncular için sesli satranç.

**Kategori:** Oyunlar, Masa

**Görseller:** `gorseller/play-simge-512.png`, `gorseller/one-cikan-1024x500.png`

## Ortak açıklama

Sesli Satranç'ta hamleni söylersin, rakibinin hamlesini dinlersin. Uygulama, görme engelli oyuncular kendi satranç tahtasında rahatça oynayabilsin diye hazırlandı: iki tarafın taşlarını da tahtanda sen oynatırsın, telefon yalnız dinler ve konuşur.

NASIL OYNANIR
Konuş düğmesine bir kez dokun ve söyle: "At Fatsa üç", "Edirne dört", "kısa rok". Mikrofon kendisi kapanır. Sütunlar şehir adıyla söylenir: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay. {okuyucu} açıkken ekranın her yerinde iki parmakla çift dokunman yeter.

NELER VAR
- Rakibin Stockfish: birden sekize kadar seviye
- Süresiz ya da süreli oyun; kalan süreyi sesle öğrenme
- Tahtayı sorma: "Bolu dörtte ne var?", "atlarım nerede?", "tahtayı oku"
- En iyi üç ya da beş hamle, artı eksi puan, açılış adı
- Oyundan sonra hatalarını dinleme ve hamle hamle analiz
- Yarım kalan oyuna sonradan devam etme
- Oyunlarım: biten oyunlarını kaydetme, hamle hamle dinleme ve analiz etme
- Konuşma hızı, işaret sesleri ve titreşim ayarları
- Görenler için ekranda tahta, koyu görünüm

GİZLİLİK
Üyelik, reklam ve izleme yok. Mikrofon yalnız sen açınca dinler, uygulama ses kaydı saklamaz.

ABONELİK
Yeni oyun başlatmak için aylık abonelik gerekir. Yeni abonelere ilk ay ücretsizdir. Deneme bitmeden iptal edilmezse abonelik ücretli sürer ve her ay kendiliğinden yenilenir. İstediğin an {mağaza} hesabından iptal edebilirsin.
Gizlilik: https://ada3838.github.io/Sesli-Satranc/gizlilik.html
Koşullar: https://ada3838.github.io/Sesli-Satranc/kosullar.html
Kaynak kodu: https://github.com/ADA3838/Sesli-Satranc

Rakip olarak Stockfish kullanılır. Stockfish GPLv3 lisanslı özgür bir yazılımdır; onu geliştirenler bu uygulamayı yapmadı ve onaylamadı. Uygulamanın kaynak kodu da GPLv3 ile sunulur.

## Abonelik kaydı

| | App Store Connect | Play Console |
|---|---|---|
| Kimlik | `com.adayazilim.seslisatranc.aylik` | abonelik `aylik`, aylık yenilenen temel plan |
| Grup | Sesli Satranç | yok |
| Görünen ad | Aylık abonelik | Aylık abonelik |
| Açıklama | Sekiz seviye, süreli oyun, analiz | Sekiz seviye, süreli oyun, analiz |
| Fiyat | Türkiye 49,99 TL (listede var mı, orada görülecek) | Türkiye 49,99 TL |
| Deneme | tanıtım teklifi: ücretsiz, 1 ay, yeni aboneler | teklif: ücretsiz, 1 ay, yeni müşteri edinme |

Uygulama fiyatı ve deneme süresini mağazadan okur; mağazada değişirse uygulamada da kendiliğinden değişir.

## Gizlilik ve veri soruları için bilgiler

Yanıtları hesap sahibi verir ve gönderir.

- Üyelik, reklam, ölçüm, çökme raporu ve kendi sunucumuz yok. Oyun ve ayarlar yalnız telefonda.
- **Apple, veri türleri:** geliştirici veri toplamıyor. Ses Apple'ın kendi konuşma tanımasına gidebilir. `PrivacyInfo.xcprivacy` buna göre hazır.
- **Google, Data safety:** ses, telefonun konuşma tanıma hizmetine (çoğu telefonda Google) gider. Google'ın sayfası sistem hizmetine giden veriyi muaf saymıyor. En temkinli yanıt: "Ses kaydı" türünü, uygulama işlevi için, isteğe bağlı ve geçici işlenen veri olarak bildirmek.
- **Yaş:** şiddet, kumar, sohbet, kullanıcı içeriği ve dış reklam yok. Uygulama içi satın alma var.
- **Şifreleme:** uygulama kendi şifrelemesini kullanmaz.

## Ekran görüntüleri

| Sıra | Ekran | Üstündeki söz | Seçenek metni |
|---|---|---|---|
| 1 | Oyun ekranı, bir hamleden sonra | Hamleni söyle, yanıtını dinle | Oyun ekranı: büyük Konuş düğmesi, altında rakibin son hamlesi |
| 2 | En iyi üç hamle ve puan | En iyi hamleyi sor | En iyi üç hamle, puanlarıyla |
| 3 | Analiz | Nerede yanlış yaptığını dinle | Bir hamlenin puanı ve oynanabilecek daha iyi hamle |
| 4 | Yeni oyun (iPhone) ya da Nasıl oynanır | Sekiz seviye, istersen süreli | Yeni oyun ekranı: renk, seviye ve süre |
| 5 | Ayarlar | Konuşma hızını seç | Ayarlar ekranı: konuşma hızı, işaret sesleri, titreşim |

- iPhone: `iphone/ekran-resimleri.sh` simülatörde alır. İki boy: 1320 x 2868 ve 1206 x 2622, saydamlıksız.
- Android: `gorseller/android` içindeki beş görüntü hazır (1080 x 1920). Uygulamanın gerçek ekranlarıdır, bilgisayarda çizilmiştir.

Gönderme sırası, tarifler ve açık riskler: `YAYIN.md`.
