#!/bin/bash
# Stockfish'in iki veri dosyasını (yaklaşık 78 MB) bir kez indirir, denetler ve uygulamaya koyar.
# Xcode her derlemede çalıştırır.
set -euo pipefail
cache="$SRCROOT/Aglar"
target="$TARGET_BUILD_DIR/$UNLOCALIZED_RESOURCES_FOLDER_PATH"
source="https://raw.githubusercontent.com/official-stockfish/networks/598af163ab1f7f0e60d48f0a21000eabe66b229f"
mkdir -p "$cache" "$target"

while read -r sum file; do
  if ! echo "$sum  $cache/$file" | shasum -a 256 -c - >/dev/null 2>&1; then
    echo "$file indiriliyor"
    curl --fail --location --silent --show-error -o "$cache/$file.part" "$source/$file"
    if ! echo "$sum  $cache/$file.part" | shasum -a 256 -c - >/dev/null 2>&1; then
      echo "error: $file eksik ya da bozuk indi, yeniden derlemeyi dene."
      exit 1
    fi
    mv "$cache/$file.part" "$cache/$file"
  fi
  cp "$cache/$file" "$target/$file"
done <<'LIST'
1111cefa11116b77161bd4b14dab4c50f26e5920c756f4861592be3dcd6de174 nn-1111cefa1111.nnue
37f18f62d772f3107e1d6aaca3898c130c3c86f2ab63e6555fbbca20635a899d nn-37f18f62d772.nnue
LIST
