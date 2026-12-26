#!/bin/bash
# Mağaza derlemesini (Release) simülatörde dener: ilk açılış, abonelik, erişilebilirlik. Hesap ve para kullanmaz.
# Kullanım: ./denetle.sh [simülatör adı]
set -euo pipefail
cd "$(dirname "$0")"
simulator="${1:-}"
if [ -z "$simulator" ]; then
  simulator="$(xcrun simctl list devices available | grep -oE 'iPhone [0-9]+[^(]*' | sed 's/ *$//' | tail -1)"
fi
[ -n "$simulator" ] || { echo "Kurulu iPhone simülatörü yok."; exit 1; }
sonuc="build/denetim-$(date +%Y%m%d-%H%M%S).xcresult"
mkdir -p build
(cd SatrancCekirdek && swift test)
kod=0
xcodebuild test -project SesliSatranc.xcodeproj -scheme Denetim -destination "platform=iOS Simulator,name=$simulator" \
  -derivedDataPath build/denetim -resultBundlePath "$sonuc" ONLY_ACTIVE_ARCH=YES > build/denetim.log 2>&1 || kod=$?
grep -E "^Test Case .*(passed|failed)|error:|ERISILEBILIRLIK" build/denetim.log | sort -u || true
echo "Ayrıntı: $sonuc"
exit "$kod"
