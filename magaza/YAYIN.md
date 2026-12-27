# Yayın tarifi

Her satırın başında kimin yapacağı yazar: **Sahip** (hesap sahibi: giriş, beyan, sözleşme), **Mac** (derleyen oturum),
**Onay** (sahibin o adım için evet demesi gerekir). Betiklerin hiçbiri mağazaya göndermez.

## A. Şimdi yapılabilenler (Mac)

27 Aralık 2026'da 1'den 6'ya kadar olan adımlar Mac'te yapıldı: simülatör denetimi 3'te 3, 12 görüntü, 16 KB için
derlenen Stockfish (16 KB bellekli bir aygıtta çalıştırılmadı), imzalı Android paketi 1.0 (5; yerine 6 derlenecek, D bölümü). Aynı gece App Store
kaydı açıldı, numara koda yazıldı, büyük yazı düzeltmesi denetimden geçti ve iPhone paketi (derleme 3) Apple'a yüklendi.
İncelemeye bir şey gönderilmedi.

1. **Mac:** `git pull` ile `yayin-hazirligi` dalını al.
2. **Mac:** `iphone/denetle.sh`. Mağaza derlemesini simülatörde dener: ilk açılış ve izinler; aboneliksiz oyun başlamaması;
   ücretsiz deneme, ücretin söylenmesi, satın alma, oynama, sürenin bitmesi; Apple'ın erişilebilirlik denetimi. Satın alma
   `iphone/Denetim/Abonelik.storekit` dosyasıyla yapılır, para ve hesap kullanılmaz.
   - Abonelik düğmesi hiç çıkmazsa: Xcode'da Denetim şemasının Test > Options bölümünde StoreKit Configuration olarak
     `Abonelik.storekit` seçili olmalı.
   - Çıktıdaki `ERISILEBILIRLIK` satırları gözle değerlendirilir.
   - VoiceOver simülatörde yoktur. Sesle okuma, iki sesin çakışması ve mikrofon yalnız gerçek telefonda görülür.
3. **Mac:** `iphone/ekran-resimleri.sh`. Görüntülere tek tek bak, sonra depoya ekle.
4. **Mac:** Android NDK'yı kur (Android Studio > SDK Manager > SDK Tools > NDK), `android/stockfish-derle.sh` çalıştır.
   Yeni `libstockfish.so` dosyasını depoya ekle. Sonra `./gradlew test`, ardından arm64 emülatörde bir hamle oyna
   (Stockfish yanıt veriyor mu). Android Studio'nun "16 KB Page Size" emülatör görüntüsü varsa onda da.
5. **Onay, Mac:** `android/imza-olustur.sh KLASÖR` yükleme anahtarını bir kez oluşturur. Anahtar ve
   `~/.gradle/gradle.properties` yedeklenir. Anahtar kaybolursa Play Console'dan yenisi istenebilir.
6. **Mac:** `android/yayin-derle.sh` ile `.aab` dosyasını derle.

## B. Kaynak kodu ve sayfalar

Mağazalar gizlilik adresini gönderimden önce ister, GPL de uygulamayı alan herkese, sınayanlara da, kaynağı sunmayı ister.
Bu yüzden depo **ilk sınayan uygulamayı almadan hemen önce** açılır.

1. **Mac:** `yayin-hazirligi` dalını `main` ile birleştir, `v1.0` etiketini koy.
2. **Onay:** GitHub'da Settings > General > Change visibility > Public. Geri alınsa da kopyalanan kod geri gelmez.
3. **Mac:** Settings > Pages: Deploy from a branch, `main`, `/docs`.
4. **Mac:** Üç sayfayı ve depoyu, oturum açılmamış bir tarayıcıda aç: `index.html`, `gizlilik.html`, `kosullar.html`.

Geçmiş 26 Aralık 2026'da tarandı: anahtar, parola, imza dosyası, takım kimliği ya da kişisel yol yok. Tek e-posta,
uygulamada da yazan iletişim adresi. Açmadan önce yeni commit'ler için yeniden bakılır.

**Açmadan önce:** Mac'ten gönderilen commit'lerin yazar satırında sahibin kişisel e-postası var; depo açılınca herkes görür.
Aşağıdakiler 27 Aralık 2026'da bir kopyada denendi: dosyalar aynı kaldı, kişisel adres kalmadı. Yayın dalının eski hâlini
sildiği için **onayla** ve ancak bütün işler gönderildikten sonra yapılır.

```bash
git config user.name ADA3838
git config user.email 295563191+ADA3838@users.noreply.github.com
git fetch origin && git checkout yayin-hazirligi && git merge --ff-only origin/yayin-hazirligi
git rebase 3f79ea8 --exec 'case "$(git log -1 --format=%ae)" in *@gmail.com) git commit -q --amend --no-edit --reset-author;; esac'
git diff --quiet origin/yayin-hazirligi && echo "dosyalar aynı"
git log --format='%ae%n%ce' | sort -u   # yalnız noreply adresleri kalmalı
```

Sonra `main` bu dalla ileri sarılıp gönderilir, GitHub'daki eski `yayin-hazirligi` dalı silinir. Eski commit'e numarasını
bilen biri bir süre daha ulaşabilir; tam silinmesi için GitHub desteğine yazmak gerekir.

## C. App Store

1. **Sahip:** App Store Connect'e giriş. Business bölümünde Paid Apps sözleşmesi, banka ve vergi bilgisi "Active" olmalı;
   değilse abonelik satılamaz. AB'de satılacaksa tacir (DSA) durumu bildirilmiş olmalı.
2. **Onay, Mac (27 Aralık 2026, yapıldı):** Yeni uygulama kaydı: iOS, "Sesli Satranç", Türkçe, `com.adayazilim.seslisatranc`, SKU `sesli-satranc`.
   Ad başkasındaysa burada belli olur.
3. **Mac:** Verilen numarayı `iphone/SesliSatranc/Pages.swift` içindeki `appID`'ye yaz, depoya gönder.
4. **Mac:** Abonelik grubu ve aboneliği `MAGAZA.md` tablosuna göre taslak olarak gir: fiyat, ilk ay ücretsiz teklif,
   Türkçe ad, inceleme için abonelik ekranının görüntüsü.
5. **Mac:** `iphone/yayin-derle.sh TAKIM_KİMLİĞİ`. Betik Release derler, imzalar ve denetler. Apple, Xcode 26 ya da
   yenisiyle derlenmiş sürüm ister.
6. **Onay, Mac:** Çıkan `.ipa` dosyasını yükle (Transporter ya da `xcrun altool --upload-app`).
7. **Mac:** Metinleri, görüntüleri, destek ve gizlilik adresini, inceleme notunu gir. Aboneliği 1.0 sürümüne ekle:
   ilk abonelik uygulamayla birlikte incelenir.
8. **Sahip:** Beyanlar: uygulama gizliliği, yaş sınırı soruları, şifreleme sorusu, içerik hakları. Önerilen yanıtlar `YANITLAR.md` içinde.
9. **Sahip (önerilir):** TestFlight'tan kurup denemeyi başlatmak. TestFlight'ta satın almadan para alınmaz.
10. **Onay:** Add for Review, Submit.

## D. Google Play: önce kapalı test

1. **Sahip:** Play Console'a giriş. Hesap 13 Kasım 2023'ten sonra açılmış kişisel hesapsa üretimden önce en az 12 kişi
   kapalı teste katılmış ve aralıksız 14 gün kalmış olmalı. Kuruluş hesabında ya da daha eski hesapta bu şart yazmıyor.
2. **Sahip:** Create app: "Sesli Satranç", Türkçe, oyun, ücretsiz (abonelik içeride). İki beyan kutusu (program
   politikaları, ABD ihracat yasaları) ve Play App Signing koşulu hesap sahibinindir.
3. **Onay, Mac:** `.aab` dosyasını önce Internal testing'e yükle. Abonelik ancak faturalama izni olan bir dosya
   yüklendikten sonra oluşturulabilir.
4. **Mac:** Abonelik `aylik`, temel plan aylık, 49,99 TL, teklif: yeni müşteriye 1 ay ücretsiz. Etkinleştir.
5. **Mac:** Mağaza sayfası: metinler, simge, öne çıkan görsel, `gorseller/android` görüntüleri ve seçenek metinleri.
6. **Sahip:** App content: gizlilik adresi, reklam yok, uygulama erişimi (aşağıdaki giriş kodu),
   içerik derecelendirme, hedef yaş, Data safety. Bilgiler `MAGAZA.md` içinde.
7. **Mac:** Test and release > Testing > Closed testing: kanal oluştur, ülke olarak Türkiye'yi seç. Sınayanları e-posta listesi
   ya da Google Grubu olarak ekle, geri bildirim adresi `adayazilim00@gmail.com`.
8. **Sahip:** Sınayanların Google hesabı adresleri. 12 şartı için 15 kişi iyi olur: ayrılan sayılmaz.
9. **Mac:** Aynı listeyi License testing'e de ekle (Play apps settings > Monetization settings). Listede olmayan sınayandan
   abonelik ücreti gerçekten alınır.
10. **Onay:** Kapalı test sürümünü incelemeye gönder. Sürüm notu aşağıda.
11. **Mac:** Yayınlanınca katılma bağlantısını Testers sekmesinden kopyala. Bağlantı ancak uygulama yayınlanınca görünür.
12. **Sahip:** Bağlantıyı sınayanlara göndermek. Kişi önce katılır, sonra Play'den kurar.
13. 14 gün sonra **Sahip:** Dashboard > Apply for production. Sorulanlar: sınayanlar nasıl bulundu, neleri kullandılar, ne
    dediler ve nasıl toplandı; uygulama kime ne sağlar, ilk yıl beklenen kurulum; teste göre ne değişti, hazır olduğuna nasıl
    karar verildi. Yanıt çoğunlukla yedi gün içinde gelir. Bunun için sınayan sözleri ve yapılan düzeltmeler not edilir.

### Sürüm notu (kapalı test)

> Sesli Satranç'ın ilk deneme sürümü. Hamleni söyle, Stockfish'in yanıtını dinle.
> Denemeni istediğimiz: TalkBack açıkken tanıtımdan ilk hamleye kadar gitmek, bir oyunu bitirip Oyunlarım'da Analiz et'e
> girmek ve orada "sıradaki hamle" diyerek ilerlemek.
> Anlaşılmayan sözleri ve sorunları Menü'deki Bize yaz düğmesiyle bildirebilirsin.

### Sınayana gönderilecek yazı

> Merhaba, görme engelli oyuncular için sesle oynanan bir satranç uygulaması hazırladık ve denemek için yardımını istiyoruz.
> Katılmak için şu bağlantıyı aç, katıl, sonra uygulamayı Google Play'den kur: (katılma bağlantısı)
> Lütfen en az 14 gün katılımdan ayrılma ve uygulamayı birkaç kez kullan. Abonelik ekranı çıkar; deneme listesindeki
> hesabından ücret alınmaz.

### İnceleyici için giriş kodu

Google, abonelik arkasındaki bölüme inceleyicinin serbestçe girebilmesini ister; yönergeler İngilizce, kod her yerde ve
her zaman geçerli olmalı. Android 1.0 (6) ile Abonelik ekranının altına "Giriş kodu gir" düğmesi eklendi. Doğru kod
satın alma olmadan her şeyi açar, abonelik sayılmaz ve aynı ekrandan kaldırılır.

- Kod depoda, geçmişte ve pakette yazmaz: `CodeStore.kt` yalnız SHA-256 özetini tutar. Kodu depoya, commit iletisine ya da
  sürüm notuna yazma. Kod ve Play formunun metni sahibin proje dosyalarında, `Play inceleyici girisi.md` içinde.
- Kod sızarsa: yeni rastgele 20 karakter üret (I, L, O, 0 ve 1 kullanma), özetini `CodeStore.HASH` yap, sürüm numarasını
  artır, formu yenile. Eski kodla açılmış telefonlar güncellemeyle kapanır.
- **Mac:** 1.0 (5) taslakta duruyordu ve bu kodu tanımaz. `git pull`, sonra `android/yayin-derle.sh`; çıkan 1.0 (6)
  dosyası kapalı test taslağındaki 5'in yerine, sahibin onayıyla konur.
- **Mac:** Yüklemeden önce emülatörde mağaza derlemesi denenir: `./gradlew :app:assembleRelease`,
  `adb install -r app/build/outputs/apk/release/app-release.apk`. Deneme (debug) derlemesinde her şey açık olduğu için
  düğme görünmez. Yanlış kod açmamalı, doğru kod açmalı, sonra "beyaz", "bir", "Edirne dört" yazınca Stockfish yanıt
  vermeli; uygulama kapatılıp açılınca da açık kalmalı.

## E. Açık riskler

- **App Store ve GPL:** Stockfish GPLv3'tür ve iPhone'da uygulamanın içine bağlanır. Özgür Yazılım Vakfı, App Store
  koşullarının GPL ile çeliştiğini savunur. Stockfish kullanan ve kaynağı açık olan Lichess App Store'da yayındadır, yani
  uygulamada kabul ediliyor; ama Stockfish'in hak sahiplerinden biri itiraz ederse Apple uygulamayı kaldırabilir. Kaynağı
  açmak bu riski azaltır, sıfırlamaz. Android'de Stockfish ayrı bir programdır, bu çelişki orada yoktur.
- **Denenmeyenler:** VoiceOver ve TalkBack ile gerçek kullanım, gerçek mikrofonla uzun oyun, gerçek mağaza satın alması,
  Android'in gerçek bir telefonda çalışması.
- **Ad:** Google Play'de aynı adlı bir uygulama görüldü. Ad çakışması ret ya da karışıklık getirebilir.

## Kaynaklar (26 Aralık 2026'da okundu)

- Kapalı test ve 12 kişi: https://support.google.com/googleplay/android-developer/answer/14151465
- Test kanalları: https://support.google.com/googleplay/android-developer/answer/9845334
- Ücretsiz deneme satın alması: https://support.google.com/googleplay/android-developer/answer/6062777
- Play görüntüleri: https://support.google.com/googleplay/android-developer/answer/9866151
- App Store görüntüleri: https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications/
- Apple'ın sürüm şartları: https://developer.apple.com/news/upcoming-requirements/
