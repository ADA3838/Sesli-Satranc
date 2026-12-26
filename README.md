# Sesli Satranç

Görme engelli oyuncuların Stockfish'e karşı Türkçe konuşarak oynadığı satranç uygulaması.

- `iphone`: iPhone uygulaması, açılışı `iphone/BENIOKU.md` içinde.
- `android`: Android uygulaması, açılışı `android/BENIOKU.md` içinde.

- `ortak/metinler.py`: tanıtım, yardım, gizlilik ve hakkında metinlerinin tek kaynağı; iki uygulamanın metin
  dosyasını ve `docs` içindeki web sayfalarını üretir.
- `magaza`: mağaza metinleri, simge, görüntüler ve yayın tarifi (`YAYIN.md`).

Abonelik: yeni oyun başlatmak abonelik ister; başlamış oyun abonelik bitse de tamamlanır. Kural
çekirdekteki `canStart` ile tek yerdedir. Geliştirme (debug) derlemesinde her şey açıktır.

## Lisans

Geliştirici: Ada Yazılım. Uygulama GPLv3 ile sunulur (`LICENSE`), çünkü Stockfish GPLv3 ile dağıtılır.
Android'deki Stockfish: resmî kaynağın `sf_17` etiketi, değiştirilmeden, `android/stockfish-derle.sh` ile derlenir.
iPhone'daki Stockfish: chesskit-engine 0.7.0 (MIT) içindeki Stockfish 17. Açılış adları: lichess-org/chess-openings (CC0).
