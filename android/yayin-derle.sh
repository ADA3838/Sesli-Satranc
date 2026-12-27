#!/bin/bash
# Google Play dosyasını (.aab) derler ve denetler. Hiçbir yere GÖNDERMEZ.
# Önce bir kez: ./stockfish-derle.sh ve ./imza-olustur.sh ANAHTAR_KLASÖRÜ
set -euo pipefail
cd "$(dirname "$0")"
grep -qs '^SESLI_SATRANC_ANAHTAR=' "$HOME/.gradle/gradle.properties" || { echo "Önce ./imza-olustur.sh çalıştır."; exit 1; }
./gradlew test :app:bundleRelease
aab="$PWD/app/build/outputs/bundle/release/app-release.aab"
# Dosyada geliştirme imzası ya da imzasızlık kalmasın.
imza="$(keytool -printcert -jarfile "$aab")"
echo "$imza" | grep -q "CN=Ada Yazilim" || { echo "DURDU: dosya yükleme anahtarıyla imzalı değil."; exit 1; }
unzip -l "$aab" | grep "lib/arm64-v8a/libstockfish.so" >/dev/null || { echo "DURDU: Stockfish dosyası yok."; exit 1; }
echo "Hazır, gönderilmedi: $aab"
grep -E "versionCode|versionName" app/build.gradle.kts
