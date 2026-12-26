# Sesli Satranç, Android

Görme engelli bir oyuncunun Stockfish'e karşı Türkçe konuşarak oynadığı denemenin Android sürümü.
iPhone sürümüyle aynı kuralları, sözleri ve özellikleri kullanır.

## Açmak için

1. Klasörü Android Studio'da aç ve eksik parçaları indirmesini bekle (Android SDK 36).
2. Telefonu bağla, Run'a bas. Android 8 ya da yenisi ve 64 bit ARM işlemcili bir telefon gerekir.

Bilgisayardaki emülatörün çoğu Intel işlemcili olduğu için Stockfish orada açılmaz. Apple işlemcili
Mac'te arm64 emülatör kullanılabilir.

## Konuşmak için

Büyük Konuş düğmesine bir kez dokun ve söyle. Söz anlaşılınca mikrofon kendisi kapanır, kapandığını
kısa bir ses bildirir. Söz anlaşılmazsa uygulama konuşmaz, kısa bir ses çalar ve titreşir.
TalkBack açıkken ekranın her yerinde iki parmakla çift dokunma da mikrofonu açar.

Söylenebilecekler iPhone'dakiyle aynıdır: "Edirne dört", "At Fatsa üç", "kısa rok", "yeni oyun, seviye üç,
siyah benim, on dakika artı beş saniye", "en iyi beş hamle", "kim önde", "Bolu dörtte ne var", "atlarım
nerede", "tahtayı oku", "beyaz taşlar", "tekrar söyle", "geri al", "analiz", "hangi açılış", "hatalarım", "oyunu bitir", "yardım".

"At" sözü duyulmadıysa ve kareye hem at hem piyon gidebiliyorsa uygulama "at mı, piyon mu?" diye sorar;
"piyon Fatsa üç" dersen sormaz.

## Yeni oyun ekranı

Renk, seviye ve sürenin yanında her hamleden sonra verilecek bilgiler seçilir: artı eksi puanı, en iyi
3 ya da 5 hamle ve açılış adı. Her biri kapalı, yalnız yazı, yalnız ses ya da ikisi olabilir; TalkBack'te
satırın üstünde parmağını yukarı ya da aşağı kaydır. İstenirse hamle oynanmadan önce "doğru mu?" diye
sorulur. Seçimler bir sonraki oyunda hazır gelir.

## Dosyalar

- `cekirdek`: kurallar, Türkçe anlama, oyunun akışı ve Stockfish'le konuşma. Android'siz çalışır.
- `app`: ekran, ses ve mikrofon. `libstockfish.so` Stockfish 17'nin değiştirilmemiş resmî Android programıdır.
- Testler: `STOCKFISH=/yol/stockfish ./gradlew test`. Yol verilmezse Stockfish isteyen testler atlanır.

## Bilinmesi gerekenler

- Ses tanıma telefonun kendi servisidir, çoğu telefonda Google'ındır. Çevrimdışı Türkçe paketi yoksa
  internet ister ve ses Google'a gider.
- Resmî Stockfish dosyası 16 KB bellek sayfası kullanan telefonlarda açılmaz. Mağaza derlemesinden
  önce `./stockfish-derle.sh` çalıştırılır (Android NDK ister); eski dosyayla mağaza derlemesi kendisi durur.
- Debug derlemesinde abonelik istenmez. Mağaza derlemesi fiyatı ve aboneliği Google Play'den sorar.
- Mağaza imzasının yeri ve parolaları `~/.gradle/gradle.properties` içinde durur (`SESLI_SATRANC_ANAHTAR` ve
  yanındakiler, `app/build.gradle.kts`), depoya konmaz.
- İmza dosyası `deneme.keystore` bu depoda yoktur, proje dosyalarındaki Android zip'inin içindedir. Yalnız deneme
  kurulumları içindir. Onsuz derlenen sürüm, telefondaki eski denemenin üstüne kurulmaz; önce eskisini sil.

## Lisans

Stockfish GPLv3 ile dağıtılır (`LISANS-Stockfish-GPLv3.txt`); bu dosyanın kaynağı:
https://github.com/official-stockfish/Stockfish/tree/sf_17
Uygulamanın tamamı GPLv3 ile sunulur.
Açılış adları github.com/lichess-org/chess-openings listesinden (CC0) alınıp kısmen Türkçeleştirildi.
