# Sesli Satranç, iPhone

Görme engelli bir oyuncunun Stockfish'e karşı Türkçe konuşarak oynadığı küçük bir iPhone denemesi.
İnternet yalnız ilk derlemede ve telefonda Türkçe ses tanıma yüklü değilse gerekir.

## Açmak için

1. `SesliSatranc.xcodeproj` dosyasını Xcode 26 ya da daha yenisiyle aç.
2. Xcode'un Stockfish paketini (chesskit-engine 0.7.0) indirmesini bekle.
3. Yukarıdan bir iPhone simülatörü seç ve Run'a bas. İlk derleme Stockfish'in 78 MB veri
   dosyasını da indirir.
4. Kendi iPhone'unda denemek için hedefin Signing & Capabilities bölümünde takımını seç.
   Debug derlemesinde abonelik istenmez; Release derlemesi fiyatı ve aboneliği App Store'dan sorar.

Simülatörde mikrofon sorun çıkarırsa hamleyi alttaki kutuya yaz.

## Konuşmak için

Büyük Konuş düğmesine bir kez dokun ve söyle; VoiceOver açıkken ekranın her yerinde iki parmakla
çift dokunabilirsin. Söz anlaşılınca mikrofon kendisi kapanır, kapandığını kısa bir ses bildirir.
Söz anlaşılmazsa uygulama konuşmaz, kısa bir ses çalar ve titreşir.

"At" sözü duyulmadıysa ve kareye hem at hem piyon gidebiliyorsa uygulama "at mı, piyon mu?" diye sorar;
"piyon Fatsa üç" dersen sormaz.

## Yeni oyun ekranı

Renk, seviye ve sürenin yanında her hamleden sonra verilecek bilgiler seçilir: artı eksi puanı, en iyi
3 ya da 5 hamle ve açılış adı. Her biri kapalı, yalnız yazı, yalnız ses ya da ikisi olabilir; VoiceOver'da
satırın üstünde parmağını yukarı ya da aşağı kaydır. İstenirse hamle oynanmadan önce "doğru mu?" diye
sorulur. Seçimler bir sonraki oyunda hazır gelir.

## Neler söylenebilir

- Hamle: "Edirne dört", "At Fatsa üç", "Kale alır Denizli beş", "kısa rok"
- Oyun: "Yeni oyun, seviye üç, siyah benim, on dakika artı beş saniye" (eksik söylenen renk ve seviye sorulur), "geri al", "oyunu bitir"
- Analiz: "Analiz", "geri", "ileri", "başa dön", "on ikinci hamleye git", iki taraf için hamle, "oyuna dön"
- Soru: "Hangi açılış?", "Ne kadar sürem kaldı?", "En iyi hamle ne?" (üç hamle), "En iyi beş hamle", "Kim önde?", "Bolu dörtte ne var?", "Atlarım nerede?", "Tahtayı oku",
  "Beyaz taşlar", "Son hamle", "Tekrar söyle", "Hatalarımı söyle", "Yardım"

Sütunlar şehir adıyla söylenir: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay.
"e4" ya da Bursa, Erzurum, Gaziantep gibi yaygın başka şehirler de anlaşılır.
Uygulama emin olmadığı hamleyi oynamaz, önce sorar.

## Dosyalar

- `SatrancCekirdek`: kurallar, Türkçe anlama ve oyunun akışı. Testleri `swift test` ile çalışır.
- `SesliSatranc`: ekranlar, ses, abonelik ve Stockfish bağlantısı. `Texts.swift` elle değiştirilmez, `ortak/metinler.py` üretir.
- `aglari-kopyala.sh`: Stockfish'in veri dosyalarını indirip uygulamaya koyar.

## Lisans

Açılış adları github.com/lichess-org/chess-openings listesinden (CC0) alınıp kısmen Türkçeleştirildi.

Stockfish GPLv3 ile, chesskit-engine MIT ile dağıtılır. Uygulamanın tamamı GPLv3 ile sunulur.
