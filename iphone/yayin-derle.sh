#!/bin/bash
# App Store sürümünü derler ve denetler. Mağazaya GÖNDERMEZ; gönderme ayrı bir adımdır ve onay ister.
# Kullanım: ./yayin-derle.sh TAKIM_KİMLİĞİ
# -allowProvisioningUpdates geliştirici hesabında uygulama kimliğini ve imza belgesini kendisi açar.
set -euo pipefail
cd "$(dirname "$0")"
takim="${1:?Takım kimliğini yaz: ./yayin-derle.sh ABCDE12345}"
if grep -q 'static let appID = ""' SesliSatranc/Pages.swift; then
  echo "Önce App Store Connect'teki uygulama numarasını SesliSatranc/Pages.swift içindeki appID'ye yaz."
  exit 1
fi
(cd SatrancCekirdek && swift test)
is="$PWD/build/yayin-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$is"
xcodebuild -project SesliSatranc.xcodeproj -scheme SesliSatranc -configuration Release \
  -destination 'generic/platform=iOS' -archivePath "$is/SesliSatranc.xcarchive" \
  DEVELOPMENT_TEAM="$takim" -allowProvisioningUpdates -quiet archive
cat > "$is/secenekler.plist" <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>method</key><string>app-store-connect</string>
  <key>destination</key><string>export</string>
  <key>signingStyle</key><string>automatic</string>
  <key>teamID</key><string>$takim</string>
  <key>manageAppVersionAndBuildNumber</key><false/>
  <key>uploadSymbols</key><true/>
</dict></plist>
P
xcodebuild -exportArchive -archivePath "$is/SesliSatranc.xcarchive" -exportOptionsPlist "$is/secenekler.plist" \
  -exportPath "$is" -allowProvisioningUpdates
ipa="$(ls "$is"/*.ipa)"
mkdir "$is/bak"
unzip -q "$ipa" -d "$is/bak"
app="$(ls -d "$is"/bak/Payload/*.app)"
bilgi() { /usr/libexec/PlistBuddy -c "Print :$1" "$app/Info.plist"; }
dur() { echo "DURDU: $1"; exit 1; }
[ "$(bilgi CFBundleIdentifier)" = com.adayazilim.seslisatranc ] || dur "kimlik yanlış"
[ "$(ls "$app"/*.nnue | wc -l | tr -d ' ')" = 2 ] || dur "Stockfish'in iki veri dosyası yok"
[ -f "$app/PrivacyInfo.xcprivacy" ] || dur "gizlilik bildirimi yok"
[ -f "$app/gpl3.txt" ] || dur "lisans metni yok"
# Bu söz yalnız abonelik istemeyen deneme derlemesinde bulunur.
if grep -qa "Bu bir deneme s" "$app/SesliSatranc"; then dur "bu bir deneme derlemesi"; fi
if codesign -d --entitlements - --xml "$app" 2>/dev/null | plutil -convert json -o - - | grep -q '"get-task-allow":true'; then
  dur "imza geliştirme imzası"
fi
echo "Hazır, gönderilmedi: $ipa"
echo "Sürüm $(bilgi CFBundleShortVersionString), derleme $(bilgi CFBundleVersion), $(bilgi DTSDKName)"
