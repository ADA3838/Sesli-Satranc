#!/bin/bash
# App Store görüntülerini simülatörde alır: ../magaza/gorseller/iphone. Hiçbir yere göndermez.
# Kullanım: ./ekran-resimleri.sh
set -euo pipefail
cd "$(dirname "$0")"
kimlik=com.adayazilim.seslisatranc
hedef=../magaza/gorseller/iphone
mkdir -p "$hedef"

# Verilen adlardan kurulu olan ilk simülatör.
bul() {
  local ad no
  for ad in "$@"; do
    no="$(xcrun simctl list devices available | grep -F "$ad (" | grep -oE '[0-9A-F]{8}(-[0-9A-F]{4}){3}-[0-9A-F]{12}' | head -1 || true)"
    if [ -n "$no" ]; then echo "$no"; return; fi
  done
  echo "Simülatör yok: $*. Xcode > Settings > Components ya da Devices bölümünden ekle." >&2
  exit 1
}
buyuk="$(bul "iPhone 18 Pro Max" "iPhone 17 Pro Max" "iPhone 16 Pro Max")"  # 1320 x 2868
orta="$(bul "iPhone 18 Pro" "iPhone 17 Pro" "iPhone 16 Pro")"                # 1206 x 2622

xcodebuild -project SesliSatranc.xcodeproj -scheme SesliSatranc -configuration Debug \
  -destination "platform=iOS Simulator,id=$buyuk" -derivedDataPath build/ekran -quiet build
uygulama=build/ekran/Build/Products/Debug-iphonesimulator/SesliSatranc.app

cek() { # simülatör, boy adı
  xcrun simctl bootstatus "$1" -b >/dev/null
  xcrun simctl ui "$1" appearance light
  xcrun simctl status_bar "$1" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3 --cellularBars 4
  xcrun simctl install "$1" "$uygulama"
  local sira=1 sahne bekle
  # Oyunlu sahnelerde uygulama her sözün yanıtını okuyup bitirir, süre bundandır.
  while read -r sahne bekle; do
    xcrun simctl launch --terminate-running-process "$1" "$kimlik" \
      -sahne "$sahne" -tanitimGoruldu YES -yarimOyun "" -hiz veryFast >/dev/null
    sleep "$bekle"
    xcrun simctl io "$1" screenshot --type=jpeg "$hedef/$2-$sira-$sahne.jpg" >/dev/null
    sira=$((sira + 1))
  done <<'L'
oyun 60
soru 85
analiz 75
yeni 8
yardim 8
ayarlar 8
L
  xcrun simctl status_bar "$1" clear
}
cek "$buyuk" buyuk
cek "$orta" orta
sips -g pixelWidth -g pixelHeight "$hedef"/*.jpg
echo "Hepsine tek tek bak: oyun sahnelerinde son yanıt ekranda değilse bekleme süresini artır."
