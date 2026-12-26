// Türkçe söylenen hamleleri ve komutları anlar.

import Foundation

public enum Command: Equatable, Sendable {
  case newGame(level: Int?, side: SideChoice?, clock: ClockChoice?)
  /// Renk sorusuna tek başına yanıt: "siyah", "rastgele"
  case side(SideChoice)
  case clock, opening, same
  case analysis, leaveAnalysis
  /// Analizde yarım hamle sayısı; geri eksidir.
  case step(Int)
  case goToStart, goToEnd, goToMove(Int)
  case setLevel(Int)
  case bestMoves(Int)
  case evaluate, readBoard, lastMove, history, takeBack, review
  case repeatLast, help, resign, whoseTurn, yes, no
  case squareInfo(Square)
  /// kind nil ise bütün taşlar; mine nil ise iki taraf.
  case whereIs(kind: Kind?, mine: Bool?)
  /// "beyaz taşlar", "siyah atlar nerede"
  case pieces(Side, Kind?)
}

public enum SideChoice: String, Codable, Sendable { case white, black, random }
public enum ClockChoice: Equatable, Sendable { case timed(TimeControl), untimed }

public enum MoveResult: Equatable, Sendable {
  /// uncertain: bir sözcük tahminle eşleşti, oynamadan önce sorulmalı.
  case legal(Move, uncertain: Bool)
  case ambiguous([Move])
  case illegal(Spoken)
  case notAMove
}

/// Bir cümleden çıkan hamle parçaları.
public struct Spoken: Equatable, Sendable {
  public var piece: Kind?
  public var squares: [Square] = []
  public var fromFile: Int?
  public var capture = false
  public var promotion: Kind?
  /// true kısa rok, false uzun rok
  public var castleShort: Bool?
  public var saysCastle = false
  /// Karenin önünde "at" sözünün yanlış duyulmuş hali var: "ad Fatsa üç"
  public var soundsLikeKnight = false
  public var uncertain = false
}

public enum Turkish {
  /// Her sütun için ilk sözcük, uygulamanın kendi söylediği sözcüktür.
  public static let fileWords: [[String]] = [
    ["ankara", "adana", "antalya", "amasya"],
    ["bolu", "bursa", "balıkesir", "batman"],
    ["ceyhan", "cide", "cizre", "çanakkale", "çorum"],
    ["denizli", "diyarbakır", "düzce"],
    ["edirne", "erzurum", "elazığ", "eskişehir"],
    ["fatsa", "fethiye", "foça"],
    ["giresun", "gaziantep", "gebze"],
    ["hatay", "hopa", "hakkari"],
  ]
  static let letterNames: [[String]] = [
    ["a"], ["b", "be"], ["c", "ce", "ç"], ["d", "de"], ["e"], ["f", "fe"], ["g", "ge"],
    ["h", "he", "ha", "haş"],
  ]
  static let rankStems: [[String]] = [
    ["1", "bir"], ["2", "iki"], ["3", "üç", "uç"], ["4", "dört", "dörd", "dort"],
    ["5", "beş", "bes"], ["6", "altı", "alti"], ["7", "yedi"], ["8", "sekiz"],
  ]
  static let suffixes: Set<String> = [
    "", "e", "a", "ye", "ya", "i", "ı", "u", "ü", "yi", "yı", "yu", "yü", "de", "da", "te", "ta",
    "den", "dan", "ten", "tan", "deki", "daki", "teki", "taki", "nin", "nın", "nun", "nün", "in",
    "ın", "un", "ün", "le", "la", "yle", "yla", "m", "ım", "im",
  ]
  static let pieceStems: [(String, Kind)] = [
    ("şah", .king), ("sah", .king), ("vezir", .queen), ("kale", .rook), ("fil", .bishop),
    ("fiil", .bishop), ("at", .knight), ("piyon", .pawn), ("piyade", .pawn),
  ]
  static let captureWords: Set<String> = [
    "al", "alır", "alıyor", "aldı", "alsın", "alıyorum", "yer", "yiyor", "yiyorum", "yedi", "yesin",
    "kırar", "kır", "x",
  ]

  /// Ses tanımanın kısa "at" sözü yerine yazabildikleri.
  static let knightLike: Set<String> = [
    "a", "ad", "adı", "ah", "ak", "ap", "art", "as", "et", "had", "hat", "hatt", "kat", "ot", "sat",
    "yat", "atla", "atlar",
  ]

  // MARK: Metni parçalama

  /// Türkçe küçük harf: I → ı, İ → i.
  public static func lowercase(_ text: String) -> String {
    String(
      text.map { c -> String in
        switch c {
        case "I": return "ı"
        case "İ": return "i"
        default: return c.lowercased()
        }
      }.joined())
  }

  /// "At f3'e" → ["at", "f", "3"]
  public static func tokens(_ text: String) -> [String] {
    var out: [String] = []
    var word = ""
    var inSuffix = false
    var afterDigit = false  // sözcük bir rakama bitişik başladı: "4te", ama "g1f3" değil
    func flush(beforeDigit: Bool = false) {
      if !word.isEmpty, !afterDigit || beforeDigit || !suffixes.contains(word) { out.append(word) }
      word = ""
      afterDigit = false
    }
    for c in lowercase(text.replacingOccurrences(of: "+", with: " artı ")) {
      if c == "'" || c == "’" || c == "‘" {
        flush()
        inSuffix = true
      } else if c.isNumber {
        // Her rakam ayrı: "24" iki ayrı sıra numarasıdır.
        flush(beforeDigit: true)
        out.append(String(c))
        inSuffix = false
        afterDigit = true
      } else if c.isLetter {
        if !inSuffix { word.append(c) }
      } else {
        flush()
        inSuffix = false
      }
    }
    flush()
    return out
  }

  static func hasStem(_ token: String, _ stem: String) -> Bool {
    token.hasPrefix(stem) && suffixes.contains(String(token.dropFirst(stem.count)))
  }

  static func distance(_ a: String, _ b: String) -> Int {
    let a = Array(a), b = Array(b)
    var row = Array(0...b.count)
    for i in 0..<a.count {
      var previous = row[0]
      row[0] = i + 1
      for j in 0..<b.count {
        let cost = a[i] == b[j] ? previous : previous + 1
        previous = row[j + 1]
        row[j + 1] = min(cost, row[j] + 1, row[j + 1] + 1)
      }
    }
    return row[b.count]
  }

  static func rank(_ token: String) -> Int? {
    rankStems.firstIndex { $0.contains { hasStem(token, $0) } }
  }

  static func cityFile(_ token: String) -> Int? {
    fileWords.firstIndex { $0.contains { hasStem(token, $0) } }
  }

  /// Yanlış duyulmuş şehir adı: "fasta" → fatsa. Yalnız tek bir sütuna yakınsa.
  static func fuzzyCityFile(_ token: String) -> Int? {
    guard token.count >= 4 else { return nil }
    let near = fileWords.indices.filter { f in
      fileWords[f].contains { distance(token, $0) <= ($0.count >= 6 ? 2 : 1) || isSwap(token, $0) }
    }
    return near.count == 1 ? near[0] : nil
  }

  /// Yan yana iki harfi yer değiştirmiş mi?
  static func isSwap(_ a: String, _ b: String) -> Bool {
    let x = Array(a), y = Array(b)
    guard x.count == y.count else { return false }
    let diff = x.indices.filter { x[$0] != y[$0] }
    return diff.count == 2 && diff[1] == diff[0] + 1 && x[diff[0]] == y[diff[1]]
      && x[diff[1]] == y[diff[0]]
  }

  static func piece(_ token: String) -> Kind? {
    pieceStems.first { hasStem(token, $0.0) }?.1
  }

  /// "atfatsa", "atf" gibi kareye yapışmış "at" sözünün sütunu.
  static func fileAfterKnight(_ token: String) -> Int? {
    for start in ["at", "ad", "hat"] where token.hasPrefix(start) {
      let rest = String(token.dropFirst(start.count))
      if let file = cityFile(rest) ?? letterNames.firstIndex(where: { $0.contains(rest) }) {
        return file
      }
    }
    return nil
  }

  // MARK: Hamle parçaları

  public static func parse(_ text: String) -> Spoken {
    let t = tokens(text)
    var s = Spoken()
    var i = 0
    var pieceAfterSquare: Kind?
    while i < t.count {
      let token = t[i]
      let nextRank = i + 1 < t.count ? rank(t[i + 1]) : nil
      let city = cityFile(token)
      let letter = nextRank == nil ? nil : letterNames.firstIndex { $0.contains(token) }
      if let file = city ?? letter {
        if let nextRank {
          s.squares.append(Square(file: file, rank: nextRank))
          pieceAfterSquare = nil
          i += 2
          // "Edirne iki dört": aynı sütunda ikinci kare.
          if i < t.count, t[i] != "yedi", let r = rank(t[i]) {
            s.squares.append(Square(file: file, rank: r))
            i += 1
          }
          continue
        }
        s.fromFile = file
      } else if ["rok", "rock", "roku", "ruk", "kısarok", "uzunrok"].contains(token) {
        s.saysCastle = true
      } else if let kind = piece(token) {
        if s.squares.isEmpty {
          s.piece = s.piece ?? kind
        } else if kind != .king, kind != .pawn {
          // Sondaki "şah" tehdit bildirir, taş değildir.
          pieceAfterSquare = pieceAfterSquare ?? kind
        }
      } else if captureWords.contains(token) {
        s.capture = true
      } else if let nextRank, s.squares.isEmpty, let file = fileAfterKnight(token) {
        s.squares.append(Square(file: file, rank: nextRank))
        s.soundsLikeKnight = true
        i += 2
        continue
      } else if let nextRank, let file = fuzzyCityFile(token) {
        s.squares.append(Square(file: file, rank: nextRank))
        s.uncertain = true
        pieceAfterSquare = nil
        i += 2
        continue
      } else if knightLike.contains(token), s.squares.isEmpty {
        s.soundsLikeKnight = true
      } else if let kind = ["kale", "vezir", "piyon"].first(where: { distance(token, $0) == 1 }) {
        if s.squares.isEmpty, s.piece == nil {
          s.piece = piece(kind)
          s.uncertain = true
        }
      }
      i += 1
    }
    s.promotion = pieceAfterSquare
    if s.saysCastle {
      let words = Set(t)
      if words.contains("kısa") || words.contains("küçük") || words.contains("kısarok") {
        s.castleShort = true
      } else if words.contains("uzun") || words.contains("büyük") || words.contains("uzunrok") {
        s.castleShort = false
      }
    }
    return s
  }

  public static func move(_ text: String, in position: Position) -> MoveResult {
    let s = parse(text)
    let legal = position.legalMoves
    if s.saysCastle {
      let castles = legal.filter {
        position.isCastling($0) && (s.castleShort == nil || ($0.to.file == 6) == s.castleShort)
      }
      switch castles.count {
      case 0: return .illegal(s)
      case 1: return .legal(castles[0], uncertain: false)
      default: return .ambiguous(castles)
      }
    }
    guard let to = s.squares.last else { return .notAMove }
    let from = s.squares.count >= 2 ? s.squares[s.squares.count - 2] : nil

    func matches(_ kind: Kind?) -> [Move] {
      legal.filter { m in
        m.to == to && (from == nil || m.from == from)
          && (s.fromFile == nil || m.from.file == s.fromFile)
          && (kind == nil || position[m.from]?.kind == kind)
          && (!s.capture || position.captured(by: m) != nil)
          && (m.promotion == nil || m.promotion == (s.promotion ?? .queen))
      }
    }
    if s.piece == nil, s.soundsLikeKnight {
      let knights = matches(.knight)
      if !knights.isEmpty {
        return knights.count == 1 ? .legal(knights[0], uncertain: true) : .ambiguous(knights)
      }
    }
    // Taş adı yoksa hamle piyonundur, "Edirne dört" gibi.
    var found = matches(s.piece ?? (from == nil ? .pawn : nil))
    var guessed = false
    if found.isEmpty, s.piece == nil, from == nil {
      found = matches(nil)
      guessed = true
    } else if s.piece == nil, from == nil, s.fromFile == nil {
      // Kısa "at" sözü duyulmamış olabilir: at da gidebiliyorsa sorulur.
      found = matches(.knight) + found
    }
    switch found.count {
    case 0: return .illegal(s)
    case 1: return .legal(found[0], uncertain: s.uncertain || guessed)
    default: return .ambiguous(found)
    }
  }

  /// "Hangi at?" sorusuna verilen yanıtla seçenekleri daraltır.
  public static func narrow(_ moves: [Move], with text: String, in position: Position) -> [Move] {
    var s = parse(text)
    if s.piece == nil, s.soundsLikeKnight || !knightLike.isDisjoint(with: tokens(text)) {
      s.piece = .knight
    }
    guard s.piece != nil || !s.squares.isEmpty || s.fromFile != nil || s.castleShort != nil
      || !Set(tokens(text)).isDisjoint(with: ["kısa", "uzun"])
    else { return moves }
    let words = Set(tokens(text))
    return moves.filter { m in
      (s.piece == nil || position[m.from]?.kind == s.piece)
        && s.squares.allSatisfy { $0 == m.from || $0 == m.to }
        && (s.fromFile == nil || m.from.file == s.fromFile)
        && (!words.contains("kısa") || m.to.file == 6)
        && (!words.contains("uzun") || m.to.file == 2)
    }
  }

  // MARK: Komutlar

  public static func command(_ text: String) -> Command? {
    let t = tokens(text)
    let words = Set(t)
    let line = " " + t.joined(separator: " ") + " "
    func has(_ phrases: String...) -> Bool { phrases.contains { line.contains(" " + $0) } }
    let s = parse(text)

    if let square = s.squares.first,
      has("ne var", "kim var", "hangi taş", "ne duruyor", "boş mu", "dolu mu", "kimin")
    {
      return .squareInfo(square)
    }
    if !s.squares.isEmpty || s.saysCastle { return nil }

    var level: Int?
    if let i = t.firstIndex(where: { $0.hasPrefix("seviye") }) {
      if i + 1 < t.count { level = rank(t[i + 1]) }
      if level == nil, i > 0 {
        level = rank(t[i - 1]) ?? ordinals.firstIndex(of: t[i - 1])
      }
      level = level.map { $0 + 1 }
    }
    let side: SideChoice? =
      has("beyaz") ? .white : has("siyah") ? .black
      : has("rastgele", "rasgele", "fark etmez", "farketmez") ? .random : nil
    if side == .white || side == .black, has("taş", "nerede", "nerde") {
      return .pieces(side == .white ? .white : .black, kind(in: t))
    }
    let numbers = numbers(in: text)
    let clock = clock(t, numbers)
    if has("yeni oyun", "yeniden başla", "baştan başla", "yeni bir oyun")
      || clock != nil
      || (side != nil
        && (level != nil || has("benim", "ben ", "olayım", "oynayayım", "alayım", "istiyorum")))
    {
      return .newGame(level: level, side: side, clock: clock)
    }
    if let side, t.count <= 2 { return .side(side) }
    if let level { return .setLevel(level) }

    if has(
      "analizden", "analizi kapat", "analizi bitir", "analizi bırak", "oyuna dön", "oyuna geri dön",
      "oyuna devam")
    {
      return .leaveAnalysis
    }
    if has("analiz") { return .analysis }
    if has("dakikam", "sürem", "süre", "saat", "ne kadar kaldı", "kaç saniye") { return .clock }
    if has("açılış") { return .opening }
    if has("başa dön", "başa git", "en başa", "ilk hamleye", "başlangıca") { return .goToStart }
    if has("sona git", "sona dön", "en sona", "son hamleye", "son konuma") { return .goToEnd }
    if has("hamleye git", "hamleye dön", "hamleyi göster", "hamleye gel"), let n = numbers.first {
      return .goToMove(n)
    }
    if has(
      "terk", "pes ", "bitir", "bitsin", "bırak", "sonlandır", "çık", "teslim", "oyunu kapat",
      "oyunu iptal", "oyunu durdur", "vazgeçiyorum", "oynamak istemiyorum")
    {
      return .resign
    }
    if has("geri al") { return .takeBack }
    if has("ileri", "sonraki") { return .step(max(1, numbers.first ?? 1)) }
    if has("geri", "önceki") { return .step(-max(1, numbers.first ?? 1)) }
    if has("en iyi", "ipucu", "öner", "ne oynayayım", "ne oynamalıyım") {
      if has("tek hamle", "bir hamle") { return .bestMoves(1) }
      // "En iyi beş hamle"; sayı söylenmezse üç.
      return .bestMoves(t.lazy.compactMap(rank).first.map { min($0 + 1, 5) } ?? 3)
    }
    if has("kim önde", "önde kim", "kim kazanıyor", "önde miyim", "değerlendir", "durum ne") {
      return .evaluate
    }
    if has("hatalar", "hatam", "yorumla", "incele") { return .review }
    if has("son beş hamle", "son 5 hamle", "hamleleri", "bütün hamleler") { return .history }
    if has("son hamle", "ne oynadı") { return .lastMove }
    if has("sıra kim", "kimin sırası", "sıra bende") { return .whoseTurn }
    if has("nerede", "nerde", "taşlar") {
      let mine: Bool? =
        has("rakib", "rakip", "senin", "onun") ? false
        : t.contains { $0.hasSuffix("ım") || $0.hasSuffix("im") || $0.hasSuffix("um") } ? true : nil
      return .whereIs(kind: kind(in: t), mine: mine)
    }
    if has("tahta", "konum") { return .readBoard }
    if has("yardım", "ne diyebilirim", "komutlar", "neler söyle") { return .help }
    if has("tekrar", "bir daha", "yeniden söyle", "anlamadım", "duymadım", "kaçırdım", "efendim") { return .repeatLast }
    if has("aynı") { return .same }
    if !words.isDisjoint(with: ["hayır", "yok", "olmaz", "iptal", "vazgeç", "yanlış"]) { return .no }
    if !words.isDisjoint(with: ["evet", "olur", "tamam", "doğru", "aynen", "oyna", "eminim"]) { return .yes }
    return nil
  }

  /// Çoğul ya da ekli söylenmiş taş adı: "atlarım", "kaleler"
  private static func kind(in t: [String]) -> Kind? {
    t.lazy.compactMap { tok in
      pieceStems.first { tok.hasPrefix($0.0) && $0.0 != "at" || hasStem(tok, $0.0)
        || ($0.0 == "at" && ["atlar", "atlarım", "atları", "atların", "atın"].contains(tok)) }?.1
    }.first
  }

  /// "On dakika", "10 dakika artı 5 saniye", "beş artı üç", "süresiz"
  private static func clock(_ t: [String], _ numbers: [Int]) -> ClockChoice? {
    if t.contains(where: { $0.hasPrefix("süresiz") || $0.hasPrefix("saatsiz") }) { return .untimed }
    let hasMinutes = t.contains { $0.hasPrefix("dakika") }
    let hasPlus = t.contains("artı")
    guard hasMinutes || (hasPlus && numbers.count >= 2) else { return nil }
    // Seviye sayısı süre değildir: "seviye üç, on dakika"
    var left = numbers
    if let i = t.firstIndex(where: { $0.hasPrefix("seviye") }) {
      let level = (i + 1 < t.count ? rank(t[i + 1]) : nil) ?? (i > 0 ? rank(t[i - 1]) : nil)
      if let level, let at = left.firstIndex(of: level + 1) { left.remove(at: at) }
    }
    guard let minutes = left.first, (1...180).contains(minutes) else { return nil }
    let increment = left.count > 1 ? min(left[1], 60) : 0
    return .timed(TimeControl(minutes: minutes, increment: increment))
  }

  private static let units = [
    "bir": 1, "iki": 2, "üç": 3, "dört": 4, "beş": 5, "altı": 6, "yedi": 7, "sekiz": 8, "dokuz": 9,
    "birinci": 1, "ilk": 1, "ikinci": 2, "üçüncü": 3, "dördüncü": 4, "beşinci": 5, "altıncı": 6,
    "yedinci": 7, "sekizinci": 8, "dokuzuncu": 9,
  ]
  private static let tens = [
    "on": 10, "yirmi": 20, "otuz": 30, "kırk": 40, "elli": 50, "altmış": 60, "yetmiş": 70,
    "seksen": 80, "doksan": 90, "onuncu": 10, "yirminci": 20, "otuzuncu": 30, "kırkıncı": 40,
    "ellinci": 50, "altmışıncı": 60,
  ]

  /// Cümledeki sayılar: "on beş dakika artı 3" → [15, 3]
  static func numbers(in text: String) -> [Int] {
    var found: [Int] = []
    var openTens = false
    var word = ""
    func flush() {
      defer { word = "" }
      if word.isEmpty { return }
      if let n = Int(word) {
        found.append(n)
        openTens = false
      } else if let n = tens[word] {
        found.append(n)
        openTens = true
      } else if let n = units[word] {
        if openTens { found[found.count - 1] += n } else { found.append(n) }
        openTens = false
      } else {
        openTens = false
      }
    }
    for c in lowercase(text) {
      let sameKind = word.last.map { $0.isNumber == c.isNumber } ?? true
      if !c.isLetter && !c.isNumber || !sameKind { flush() }
      if c.isLetter || c.isNumber { word.append(c) }
    }
    flush()
    return found
  }

  static let ordinals = [
    "birinci", "ikinci", "üçüncü", "dördüncü", "beşinci", "altıncı", "yedinci", "sekizinci",
  ]
}
