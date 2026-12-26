#!/bin/bash
# Stockfish 17'yi resmî kaynağından, 16 KB bellek sayfalı telefonlarda da açılacak biçimde derler ve
# app/src/main/jniLibs/arm64-v8a/libstockfish.so olarak koyar. Kaynakta değişiklik yapılmaz.
# Gerekenler: git, make, Android NDK (Android Studio > SDK Manager > SDK Tools > NDK).
# Kullanım: ./stockfish-derle.sh [NDK klasörü]
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
sdk="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
ndk="${1:-$(ls -d "$sdk"/ndk/* 2>/dev/null | sort -V | tail -1 || true)}"
tools="$(ls -d "$ndk"/toolchains/llvm/prebuilt/*/bin 2>/dev/null | head -1 || true)"
[ -n "$tools" ] || { echo "NDK bulunamadı. Klasörünü komutun sonuna yaz."; exit 1; }
work="$(mktemp -d)"
git clone --quiet --depth 1 --branch sf_17 https://github.com/official-stockfish/Stockfish "$work/stockfish"
cd "$work/stockfish/src"
export PATH="$tools:$PATH"
LDFLAGS="-Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384" \
  make -j"$(getconf _NPROCESSORS_ONLN)" build ARCH=armv8 COMP=ndk KERNEL=Linux
# KERNEL=Linux: Mac'te Stockfish'in Makefile'ı Android derlemesine de Mac seçenekleri ekliyor, onlarla derlenmez.
llvm-strip stockfish
llvm-readelf -lW stockfish | awk '$1 == "LOAD" { n++; if ($NF != "0x4000") kotu = 1 } END { exit (n && !kotu) ? 0 : 1 }' \
  || { echo "Dosya 16 KB sayfaya uygun çıkmadı."; exit 1; }
cp stockfish "$here/app/src/main/jniLibs/arm64-v8a/libstockfish.so"
echo "Tamam: $(git rev-parse HEAD) derlendi. Geçici klasör: $work"
