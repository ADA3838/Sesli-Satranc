#!/bin/bash
# Google Play'e yüklerken kullanılacak imza anahtarını bir kez oluşturur. Parola rastgeledir, ekrana yazılmaz;
# yalnız ~/.gradle/gradle.properties içinde durur. Anahtar ve o dosya yedeklenmeli, depoya konmamalı.
# Kullanım: ./imza-olustur.sh ANAHTAR_KLASÖRÜ
set -euo pipefail
klasor="${1:?Anahtarın duracağı klasörü yaz}"
ayar="$HOME/.gradle/gradle.properties"
if grep -qs '^SESLI_SATRANC_ANAHTAR=' "$ayar"; then
  echo "Anahtar zaten var, dokunulmadı."
  exit 0
fi
anahtar="$(cd "$klasor" && pwd)/sesli-satranc-yukleme.p12"
[ ! -e "$anahtar" ] || { echo "$anahtar zaten var ama ayarlarda yok. Üstüne yazılmadı."; exit 1; }
PAROLA="$(openssl rand -hex 24)"
export PAROLA
keytool -genkeypair -keystore "$anahtar" -storetype PKCS12 -alias yukleme -keyalg RSA -keysize 4096 -validity 10000 \
  -dname "CN=Ada Yazilim" -storepass:env PAROLA -keypass:env PAROLA
mkdir -p "$(dirname "$ayar")"
(umask 077 && touch "$ayar")
[ ! -s "$ayar" ] || [ -z "$(tail -c1 "$ayar")" ] || echo >> "$ayar"
cat >> "$ayar" <<P
SESLI_SATRANC_ANAHTAR=$anahtar
SESLI_SATRANC_PAROLA=$PAROLA
SESLI_SATRANC_AD=yukleme
SESLI_SATRANC_ANAHTAR_PAROLA=$PAROLA
P
chmod 600 "$ayar" "$anahtar"
echo "Anahtar hazır: $anahtar"
