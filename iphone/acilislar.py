#!/usr/bin/env python3
"""Lichess'in açılış listesinden (CC0) OpeningData.swift dosyasını üretir.

Kullanım: acilislar.py LISTE_KLASORU OpeningData.swift
Liste: https://github.com/lichess-org/chess-openings, a.tsv ... e.tsv
"""
import csv, re, sys

STEPS = {
    "n": [(1, 2), (2, 1), (2, -1), (1, -2), (-1, -2), (-2, -1), (-2, 1), (-1, 2)],
    "b": [(1, 1), (1, -1), (-1, 1), (-1, -1)],
    "r": [(1, 0), (-1, 0), (0, 1), (0, -1)],
}
STEPS["q"] = STEPS["k"] = STEPS["b"] + STEPS["r"]


class Board:
    def __init__(self):
        back = "rnbqkbnr"
        self.at = {(f, 0): back[f].upper() for f in range(8)}
        self.at |= {(f, 7): back[f] for f in range(8)}
        self.at |= {(f, 1): "P" for f in range(8)} | {(f, 6): "p" for f in range(8)}
        self.white, self.rights, self.ep = True, "KQkq", None

    def reaches(self, at, a, b):
        """a'daki taş b'yi tehdit ediyor mu?"""
        p, df, dr = at[a], b[0] - a[0], b[1] - a[1]
        k = p.lower()
        if k == "p":
            return abs(df) == 1 and dr == (1 if p.isupper() else -1)
        for x, y in STEPS[k]:
            for n in range(1, 2 if k in "nk" else 8):
                s = (a[0] + x * n, a[1] + y * n)
                if s == b:
                    return True
                if s in at:
                    break
        return False

    def legal(self, a, b):
        """Hamleden sonra kendi şahı tehdit altında kalmıyor mu?"""
        at = dict(self.at)
        if at[a].lower() == "p" and b == self.ep:
            del at[(b[0], a[1])]
        at[b] = at.pop(a)
        king = next(s for s, p in at.items() if p == ("K" if self.white else "k"))
        return not any(p.isupper() != self.white and self.reaches(at, s, king) for s, p in at.items())

    def push(self, san):
        san = san.rstrip("+#!?")
        home = 0 if self.white else 7
        if san in ("O-O", "O-O-O"):
            short = san == "O-O"
            king, rook = self.at.pop((4, home)), self.at.pop((7 if short else 0, home))
            self.at[(6 if short else 2, home)], self.at[(5 if short else 3, home)] = king, rook
            touched, self.ep = {(4, home)}, None
        else:
            kind, ff, fr, x, tf, tr, promo = re.fullmatch(
                r"([NBRQK]?)([a-h]?)([1-8]?)(x?)([a-h])([1-8])(?:=([NBRQ]))?", san).groups()
            to = ("abcdefgh".index(tf), int(tr) - 1)
            piece = (kind or "P") if self.white else (kind or "p").lower()
            found = []
            for a, p in self.at.items():
                if p != piece or (ff and "abcdefgh".index(ff) != a[0]) or (fr and int(fr) - 1 != a[1]):
                    continue
                if kind or x:
                    ok = self.reaches(self.at, a, to)
                else:
                    d = 1 if self.white else -1
                    one = (a[0], a[1] + d)
                    ok = one == to or (
                        a[1] == (1 if self.white else 6) and one not in self.at and (a[0], a[1] + 2 * d) == to)
                if ok and self.legal(a, to):
                    found.append(a)
            (a,) = found
            if not kind and to == self.ep:
                del self.at[(to[0], a[1])]
            self.at[to] = self.at.pop(a)
            if promo:
                self.at[to] = promo if self.white else promo.lower()
            self.ep = (a[0], (a[1] + to[1]) // 2) if not kind and abs(to[1] - a[1]) == 2 else None
            touched = {a, to}
        for right, squares in {"K": [(4, 0), (7, 0)], "Q": [(4, 0), (0, 0)],
                               "k": [(4, 7), (7, 7)], "q": [(4, 7), (0, 7)]}.items():
            if touched & set(squares):
                self.rights = self.rights.replace(right, "")
        self.white = not self.white

    def key(self):
        rows = []
        for r in range(7, -1, -1):
            row = "".join(self.at.get((f, r), "1") for f in range(8))
            rows.append(re.sub("1+", lambda m: str(len(m[0])), row))
        return f"{'/'.join(rows)} {'w' if self.white else 'b'} {self.rights or '-'}"


W=[ # uzun kalıplar önce
("Queen's Gambit Declined","Reddedilen Vezir Gambiti"),("Queen's Gambit Accepted","Kabul Edilen Vezir Gambiti"),
("King's Gambit Accepted","Kabul Edilen Şah Gambiti"),("King's Gambit Declined","Reddedilen Şah Gambiti"),
("Queen's Gambit","Vezir Gambiti"),("King's Gambit","Şah Gambiti"),
("King's Indian Attack","Şah Hint Atağı"),("Pseudo Queen's Indian Defense","Sözde Vezir Hint Savunması"),
("King's Indian Defense","Şah Hint Savunması"),("Queen's Indian Defense","Vezir Hint Savunması"),
("Queen's Indian Accelerated","Hızlandırılmış Vezir Hint"),
("Nimzo-Indian Defense","Nimzo-Hint Savunması"),("Bogo-Indian Defense","Bogo-Hint Savunması"),
("Old Indian Defense","Eski Hint Savunması"),("East Indian Defense","Doğu Hint Savunması"),
("Indian Defense","Hint Savunması"),("Slav Indian","Slav Hint"),
("Sicilian Defense","Sicilya Savunması"),("French Defense","Fransız Savunması"),
("Ruy Lopez","İspanyol Açılışı"),("Italian Game","İtalyan Açılışı"),("English Opening","İngiliz Açılışı"),
("English Defense","İngiliz Savunması"),("English Orangutan","İngiliz Orangutan"),
("Scotch Game","İskoç Açılışı"),("Four Knights Game","Dört At Açılışı"),("Three Knights Opening","Üç At Açılışı"),
("Dutch Defense","Hollanda Savunması"),("Scandinavian Defense","İskandinav Savunması"),
("Petrov's Defense","Petrov Savunması"),("Vienna Gambit","Viyana Gambiti"),("Vienna Game","Viyana Açılışı"),
("Bishop's Opening","Fil Açılışı"),("Center Game","Merkez Açılışı"),("Danish Gambit","Danimarka Gambiti"),
("Latvian Gambit","Leton Gambiti"),("Hungarian Opening","Macar Açılışı"),("Polish","Polonya"),
("Portuguese","Portekiz"),("Mexican","Meksika"),("Australian","Avustralya"),("Czech","Çek"),
("Modern Defense","Modern Savunma"),("Queen's Pawn Game","Vezir Piyonu Açılışı"),("Queen's Pawn","Vezir Piyonu"),
("King's Pawn Game","Şah Piyonu Açılışı"),("King's Pawn Opening","Şah Piyonu Açılışı"),
("King's Knight Opening","Şah Atı Açılışı"),("London System","Londra Sistemi"),
("Hippopotamus","Su Aygırı"),("Lion Defense","Aslan Savunması"),("Two Pawns","İki Piyon"),
("Kangaroo","Kanguru"),("Amsterdam Attack","Amsterdam Atağı"),
]
V=[("Exchange Variation","Değişim Varyantı"),("Advance Variation","İlerleme Varyantı"),("Classical Variation","Klasik Varyant"),
("Modern Variation","Modern Varyant"),("Main Line","Ana Devam Yolu"),("Closed","Kapalı"),("Open Sicilian","Açık Sicilya"),("Open","Açık"),
("Classical","Klasik"),("Accelerated","Hızlandırılmış"),("Dragon","Ejderha"),("Two Knights","İki At"),("Four Knights","Dört At"),("Three Knights","Üç At"),
("Four Pawns","Dört Piyon"),("English Attack","İngiliz Atağı"),("Berlin","Berlin"),("Hungarian","Macar"),("Russian","Rus"),("Scotch","İskoç"),("Dutch","Hollanda"),
("Normal Variation","Normal Varyant"),("Symmetrical","Simetrik"),("Orthodox","Ortodoks"),("Delayed","Gecikmiş"),("Reversed","Ters"),("Anti-","Anti-")]
S=[("Countergambit","Karşı Gambiti"),("Gambit","Gambiti"),("Variation","Varyantı"),("Defense","Savunması"),("Attack","Atağı"),
("Opening","Açılışı"),("Game","Açılışı"),("System","Sistemi"),("Line","Devam Yolu"),("Formation","Dizilişi"),("Trap","Tuzağı")]
def tr(n):
    for a,b in W+V+S: n=re.sub(r"(?<![\w-])"+re.escape(a)+(r"(?![\w])" if a[-1]!='-' else ''),b,n)
    n=re.sub(r"\b(\S+ (?:Karşı )?Gambiti) Accepted",r"Kabul Edilen \1",n) if 'Accepted' in n else n
    n=re.sub(r"\b(\S+ (?:Karşı )?Gambiti) Declined",r"Reddedilen \1",n) if 'Declined' in n else n
    n=n.replace(' Accepted',' (kabul)').replace(' Declined',' (ret)')
    n=re.sub(r"'s\b","",n)
    n=re.sub(r"(Kabul Edilen|Reddedilen) (\S+) \1",r"\1 \2",n)
    n=re.sub(r"\bwith ([^,:]+)",r"\1 ile",n)
    n=re.sub(r'(Klasik|Simetrik|Modern) Atağı',r'\1 Atak',re.sub(r'(Klasik|Simetrik|Modern) Varyantı',r'\1 Varyant',re.sub(r'(Klasik|Simetrik|Modern) Savunması',r'\1 Savunma',n)))
    n=re.sub(r"\band\b","ve",n)
    return n.replace(': ',', ')

out = {}
for volume in "abcde":
    with open(f"{sys.argv[1]}/{volume}.tsv", encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE):
            board = Board()
            for word in r["pgn"].split():
                if not word.endswith("."):
                    board.push(word)
            family = tr(r["name"].split(":")[0].split(", with")[0])
            out[board.key()] = (family, tr(r["name"]))
text = "// Kendiliğinden üretildi (acilislar.py). Kaynak: github.com/lichess-org/chess-openings (CC0).\n"
text += "// Her satır sekmeyle ayrılır: konum, açılış ailesi, tam ad.\n"
text += 'let openingData = """\n'
for key, (family, name) in sorted(out.items()):
    assert "\\" not in family + name and '"' not in family + name
    text += f"{key}\t{family}\t{name}\n"
with open(sys.argv[2], "w", encoding="utf-8", newline="\n") as f:
    f.write(text + '"""\n')
print(len(out))
