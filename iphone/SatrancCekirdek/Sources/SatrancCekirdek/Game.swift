// Oyunun akışı: cümleyi al, hamleyi ya da komutu uygula, söylenecek yanıtı döndür.

import Foundation

public struct EngineResult: Sendable, Equatable {
  public var bestMove: String
  /// En iyiden başlayarak, istenen sayıda.
  public var lines: [Line]
  public var centipawns: Int? { lines.first?.centipawns }
  public var mate: Int? { lines.first?.mate }

  public init(bestMove: String, lines: [Line]) {
    self.bestMove = bestMove
    self.lines = lines
  }
  public init(bestMove: String, centipawns: Int? = nil, mate: Int? = nil) {
    self.init(
      bestMove: bestMove, lines: [Line(move: bestMove, centipawns: centipawns, mate: mate)])
  }
}

public protocol ChessEngine: Sendable {
  /// skill: Stockfish "Skill Level", 0...20. lines: puanı istenen en iyi hamle sayısı.
  func search(moves: [String], skill: Int, depth: Int?, milliseconds: Int, lines: Int) async throws
    -> EngineResult
}

public struct Reply: Sendable, Equatable {
  public var text: String
  public var position: Position
  public var lastMove: Move?
  /// Uygulama yanıt bekliyor; mikrofon kendiliğinden açılabilir.
  public var isQuestion: Bool
  public var isAnalysis: Bool
  /// Söz anlaşılmadı ve bir şey değişmedi: konuşulmaz, kısa bir sesle belli edilir.
  public var isUnclear: Bool
  /// Yeni oyun ekranında hazır gelsin diye.
  public var level: Int
  /// Puan, en iyi hamleler ve açılış adı: ekranda duracak ve text'ten sonra söylenecek olanlar.
  public var shownDetails: [String]
  public var spokenDetails: [String]
  /// Bu yanıtla yeni bir oyun başladıysa seçimleri.
  public var started: GameChoice?
  /// Yeni oyun için abonelik gerekiyor: ekran abonelik düğmesini gösterir.
  public var needsSubscription = false
  /// Oyun bu yanıtla bittiyse; her bitişte bir kez gelir.
  public var finished: FinishedGame?
}

/// Yeni oyunun ayarları; nil olanlar sorulur ya da önceki oyundaki gibi kalır.
private struct Setup: Equatable {
  var side: SideChoice?
  var level: Int?
  var clock: ClockChoice?
}

/// Bir hamle dizisi ve içinde durulan yer.
private struct Board {
  var positions = [Position.start]
  var moves: [Move] = []
  var index = 0

  var position: Position { positions[index] }
  var shownPositions: ArraySlice<Position> { positions[...index] }
  var shownMoves: ArraySlice<Move> { moves[..<index] }

  mutating func push(_ move: Move) {
    if index < moves.count, moves[index] == move {
      index += 1
      return
    }
    // Geride başka bir hamle: oradan yeni bir devam yolu açılır.
    positions.removeSubrange((index + 1)...)
    moves.removeSubrange(index...)
    positions.append(position.after(move))
    moves.append(move)
    index += 1
  }

  mutating func pop() {
    positions.removeLast()
    moves.removeLast()
    index -= 1
  }
}

public actor Game {
  private enum Pending: Equatable {
    case confirmMove(Move)
    case choose([Move])
    case confirmNew(Setup)
    case askSide(Setup)
    case askLevel(Setup)
    case confirmResign
    case confirmContinue
  }

  private struct Level {
    let skill: Int
    let depth: Int
    let milliseconds: Int
  }

  /// Lichess'teki gibi 1'den 8'e; ilk seviyeler hem zayıf hem sığ düşünür.
  private static let levels = [
    Level(skill: 0, depth: 1, milliseconds: 50), Level(skill: 1, depth: 2, milliseconds: 100),
    Level(skill: 3, depth: 4, milliseconds: 150), Level(skill: 6, depth: 6, milliseconds: 200),
    Level(skill: 9, depth: 8, milliseconds: 300), Level(skill: 12, depth: 10, milliseconds: 500),
    Level(skill: 16, depth: 14, milliseconds: 800), Level(skill: 20, depth: 22, milliseconds: 1500),
  ]

  private let engine: ChessEngine
  private var game = Board()
  /// nil değilse analiz tahtası açık; oyun olduğu gibi bekler.
  private var analysis: Board?
  private var player = Side.white
  private var level: Int
  private var clock: Clock?
  private var preferences = Preferences()
  /// false: abonelik yok, yeni oyun başlatılamaz. Sürmekte olan oyun yine de sonuna kadar oynanır.
  private var canStart = true
  private var details: [(text: String, delivery: Delivery, isNew: Bool)] = []
  private var openingName: String?
  private var pending: Pending?
  private var result: String? { didSet { isEndTold = false } }
  private var isEndTold = false
  private var lastText = ""
  private var busy = false
  /// Uzun işlerden önce söylenir.
  private var announce: (@Sendable (String) async -> Void)?

  private var board: Board { analysis ?? game }
  private var position: Position { board.position }

  public init(engine: ChessEngine, level: Int = 1) {
    self.engine = engine
    self.level = min(max(level, 1), Self.levels.count)
  }

  public func setAnnouncer(_ announce: @escaping @Sendable (String) async -> Void) {
    self.announce = announce
  }

  public func setPreferences(_ new: Preferences) { preferences = new }

  public func setCanStart(_ new: Bool) { canStart = new }

  public func welcome(_ saved: SavedGame? = nil) -> Reply {
    if let saved, restore(saved) {
      pending = .confirmContinue
      return say(
        "Yarım kalan oyunun var: seviye \(level), \(Phrases.name(player)) sensin, "
          + "\(position.fullmove). hamledesin. Devam edelim mi?", question: true)
    }
    if !canStart { return offer("Sesli satranç, rakibin Stockfish. ") }
    pending = .askSide(Setup())
    return say(
      "Sesli satranç, rakibin Stockfish. Beyaz mı, siyah mı, rastgele mi olmak istersin? "
        + "Neler söyleyebileceğini duymak için yardım de.", question: true)
  }

  /// Saklanacak yarım oyun; oyun başlamadıysa ya da bittiyse nil.
  public func saved(at now: Date = Date()) -> SavedGame? {
    guard result == nil, !game.moves.isEmpty, game.position.turn == player else { return nil }
    return SavedGame(
      side: player, level: level, moves: game.moves.map(\.uci), control: clock?.control,
      playerLeft: clock?.left(at: now) ?? 0, engineLeft: clock?.engine ?? 0)
  }

  private func restore(_ saved: SavedGame) -> Bool {
    var board = Board()
    for uci in saved.moves {
      guard let move = Move(uci: uci), board.position.legalMoves.contains(move) else { return false }
      board.push(move)
    }
    guard !board.moves.isEmpty, board.position.turn == saved.side,
      !board.position.legalMoves.isEmpty, saved.control == nil || saved.playerLeft > 0
    else { return false }
    game = board
    player = saved.side
    level = saved.level
    clock = saved.control.map { Clock($0, player: saved.playerLeft, engine: saved.engineLeft) }
    return true
  }

  private func offer(_ intro: String = "") -> Reply {
    var r = say("\(intro)Yeni oyun için abonelik gerekiyor.")
    r.needsSubscription = true
    return r
  }

  /// Ses tanımanın bulduğu seçenekler, en olasısı başta. heardAt: kişinin sustuğu an.
  public func handle(_ hypotheses: [String], heardAt: Date = Date()) async -> Reply {
    if busy { return reply("Bekle, düşünüyorum.") }
    busy = true
    defer { busy = false }
    clock?.pause(at: heardAt)
    if let lost = flagged() { return lost }
    do {
      return try await respond(to: hypotheses.filter { !Turkish.tokens($0).isEmpty })
    } catch {
      return say("Stockfish yanıt vermedi. Tekrar dene ya da yeni oyun de.")
    }
  }

  // MARK: Saat

  public enum ClockEvent: Sendable, Equatable {
    case warning(String)
    case flag(Reply)
  }

  /// Rakibin hamlesi söylendi, sıra oyuncuda: süre işlemeye başlar. Lichess'teki gibi ilk hamleler
  /// beklenir. Oyun sürerken sorulan "doğru mu?" gibi sorular süreyi durdurmaz.
  public func startClock(at now: Date = Date()) {
    if !busy, result == nil, analysis == nil, !isChoosingGame, position.turn == player,
      game.moves.count >= 2
    {
      clock?.run(from: now)
    }
  }

  private var isChoosingGame: Bool {
    switch pending {
    case .askSide, .askLevel, .confirmContinue: return true
    default: return false
    }
  }

  /// Saniyede bir çağrılır.
  public func tick(at now: Date = Date()) -> ClockEvent? {
    guard !busy, let running = clock, running.runningSince != nil else { return nil }
    if running.left(at: now) <= 0 {
      clock?.pause(at: now)
      return flagged().map(ClockEvent.flag)
    }
    return clock?.warning(at: now).map { .warning("\(Phrases.time(Double($0))) kaldı.") }
  }

  /// Ekran için kalan süreler; süresiz oyunda nil.
  public func clockTimes(at now: Date = Date()) -> (player: TimeInterval, engine: TimeInterval)? {
    clock.map { ($0.left(at: now), $0.engine) }
  }

  private func flagged() -> Reply? {
    guard result == nil, let clock, clock.player <= 0 else { return nil }
    pending = nil
    // Lichess'te de mat edecek taşı olmayan rakip süreyle kazanamaz.
    let bare = Kind.allCases.allSatisfy {
      $0 == .king || game.position.squares(of: Piece(player.other, $0)).isEmpty
    }
    result =
      bare
      ? "Süren bitti, rakibin mat edecek taşı olmadığı için oyun berabere."
      : "Süren bitti, oyunu Stockfish kazandı."
    return say(result!)
  }

  private func clockText() -> String {
    guard let clock else { return "Bu oyun süresiz." }
    return "Senin \(Phrases.time(clock.player)), rakibin \(Phrases.time(clock.engine)) süresi var."
  }

  // MARK: Anlama

  private func respond(to heard: [String]) async throws -> Reply {
    guard !heard.isEmpty else { return reply(lastText, unclear: true) }

    if let question = pending {
      if Turkish.command(heard[0]) == .repeatLast { return reply(lastText, question: true) }
      pending = nil
      for text in heard {
        if let answer = try await resolve(question, text) { return answer }
      }
      // Yanıt anlaşılmadıysa soru unutulmaz.
      if heard.allSatisfy({
        Turkish.command($0) == nil && Turkish.move($0, in: position) == .notAMove
      }) {
        pending = question
        return reply(lastText, question: true)
      }
    }

    var firstIllegal: Spoken?
    for (i, text) in heard.enumerated() {
      if let command = Turkish.command(text) {
        // İlk seçenek bir hamleydiyse, sonraki seçenekteki komuta atlama.
        if firstIllegal != nil { break }
        return try await run(command)
      }
      switch Turkish.move(text, in: position) {
      case .legal(let move, let uncertain):
        if let over { return say(over) }
        if uncertain || i > 0 || (preferences.confirmsMoves && analysis == nil) {
          return confirm(move)
        }
        return try await play(move)
      case .ambiguous(let options):
        guard i == 0 else { break }
        // "At" sözü ilk seçenekte kaçmış, bir başkasında duyulmuş olabilir: evet ya da hayır yeter.
        for other in heard.dropFirst() where over == nil && !isOneKind(options) {
          if case .legal(let move, _) = Turkish.move(other, in: position), options.contains(move) {
            return confirm(move)
          }
        }
        return ask(options)
      case .illegal(let spoken):
        firstIllegal = firstIllegal ?? spoken
      case .notAMove:
        break
      }
    }
    if let over, firstIllegal != nil { return say(over) }
    if let spoken = firstIllegal { return say(explain(spoken)) }
    return reply(lastText, unclear: true)
  }

  /// Oyun bittiyse söylenecek söz; analizde hamle hep yapılabilir.
  private var over: String? {
    analysis == nil
      ? result.map { "\($0) Yeni oyun için yeni oyun, bu oyunu incelemek için analiz de." } : nil
  }

  /// nil dönerse cümle yeni bir istek olarak işlenir.
  private func resolve(_ question: Pending, _ text: String) async throws -> Reply? {
    let answer = Turkish.command(text)
    switch question {
    case .confirmMove(let move):
      if answer == .yes { return try await play(move) }
      if answer == .no { return say("Tamam, oynamadım. Hamleni yeniden söyle.") }
    case .choose(let options):
      if answer == .no { return say("Tamam. Hamleni yeniden söyle.") }
      if answer == .yes {
        // "At mı, piyon mu?" sorusuna evet yanıt değildir.
        pending = question
        return reply(lastText, question: true)
      }
      if answer != nil { return nil }
      let left = Turkish.narrow(options, with: text, in: position)
      if left.count == 1 { return try await play(left[0]) }
      if left.count > 1, left.count < options.count { return ask(left) }
    case .confirmNew(let setup):
      if answer == .yes { return try await prepare(setup) }
      if answer == .no { return say("Tamam, oyuna devam. Sıra sende.") }
    case .askSide(var setup):
      switch answer {
      case .side(let side): setup.side = side
      case .same: setup.side = player == .white ? .white : .black
      case .setLevel(let level): setup.level = level
      case .newGame(let level, let side, let clock):
        setup = Setup(side: side, level: level ?? setup.level, clock: clock ?? setup.clock)
      default: return nil
      }
      return try await prepare(setup)
    case .askLevel(var setup):
      if answer == .same {
        setup.level = level
      } else if case .newGame(let level, let side, let clock) = answer {
        setup = Setup(side: side ?? setup.side, level: level, clock: clock ?? setup.clock)
      } else if let n = Turkish.numbers(in: text).first, Turkish.parse(text).squares.isEmpty {
        guard Self.levels.indices.contains(n - 1) else {
          pending = question
          return say("Seviye birden sekize kadar olabilir. Kaçıncı seviye?", question: true)
        }
        setup.level = n
      } else {
        return nil
      }
      return try await prepare(setup)
    case .confirmResign:
      // "Bitir" diye yineleyen kişi de evet demiştir.
      if answer == .yes || answer == .resign {
        result = "Oyunu bıraktın."
        return say("Oyun bitti. Hatalarını dinlemek için hatalarım, incelemek için analiz, yeniden oynamak için yeni oyun de.")
      }
      if answer == .no { return say("Tamam, oyuna devam. Sıra sende.") }
    case .confirmContinue:
      if answer == .yes {
        await updateDetails()
        let last = Phrases.move(game.moves.last!, in: game.positions[game.index - 1])
        return say("Rakibin son hamlesi: \(last). \(turnText())")
      }
      if answer == .no {
        game = Board()
        clock = nil
        return try await prepare(Setup())
      }
    }
    return nil
  }

  private func confirm(_ move: Move) -> Reply {
    pending = .confirmMove(move)
    return say("\(Phrases.move(move, in: position)), doğru mu?", question: true)
  }

  private func isOneKind(_ options: [Move]) -> Bool {
    Set(options.map { position[$0.from]!.kind }).count == 1
  }

  private func ask(_ options: [Move]) -> Reply {
    if let over { return say(over) }
    pending = .choose(options)
    if options.allSatisfy(position.isCastling) {
      return say("Kısa rok mu, uzun rok mu?", question: true)
    }
    if !isOneKind(options) {
      let kinds = [Kind.knight, .bishop, .rook, .queen, .king, .pawn].filter { kind in
        options.contains { position[$0.from]!.kind == kind }
      }
      let names = kinds.map { "\(Phrases.name($0)) \($0 == .king || $0 == .knight ? "mı" : $0 == .pawn ? "mu" : "mi")" }
      return say("\(Phrases.square(options[0].to)): \(names.joined(separator: ", "))?", question: true)
    }
    let names = options.map {
      "\(Phrases.square($0.from)) karesindeki \(Phrases.name(position[$0.from]!.kind))"
    }
    return say("Hangisi? \(names.joined(separator: ", ya da ")).", question: true)
  }

  private func explain(_ s: Spoken) -> String {
    if s.saysCastle { return "Şu an o rok yapılamaz." }
    guard let to = s.squares.last else { return "O hamle yapılamaz." }
    let what = (s.piece.map { Phrases.capitalized(Phrases.name($0)) + " " } ?? "") + Phrases.square(to)
    let target = position[to]
    let mover = position.turn
    var why = "Bu taş oraya gidemez."
    if target?.side == mover {
      why = "Orada kendi \(Phrases.name(target!.kind)) taşın var."
    } else if s.capture, target == nil {
      why = "Orada alınacak taş yok."
    } else if position.isCheck {
      why = "Şahın tehdit altında, önce onu kurtarmalısın."
    } else if let kind = s.piece, position.squares(of: Piece(mover, kind)).isEmpty {
      why = "Tahtada \(Phrases.name(kind)) taşın yok."
    }
    return "\(what) oynanamaz. \(why)"
  }

  // MARK: Oynama

  private func push(_ move: Move) {
    game.push(move)
    result = outcome(game.position, after: game.shownPositions)
  }

  private func outcome(_ p: Position, after positions: ArraySlice<Position>) -> String? {
    if p.legalMoves.isEmpty {
      if !p.isCheck { return "Pat, oyun berabere." }
      return p.turn == player ? "Mat oldun, oyunu Stockfish kazandı." : "Mat ettin, tebrikler!"
    }
    if p.isInsufficientMaterial { return "Mat edecek taş kalmadı, oyun berabere." }
    if p.halfmoves >= 100 { return "Elli hamle kuralıyla oyun berabere." }
    let key = p.repetitionKey
    if positions.filter({ $0.repetitionKey == key }).count >= 3 {
      return "Aynı konum üç kez oluştu, oyun berabere."
    }
    return nil
  }

  private func play(_ move: Move) async throws -> Reply {
    if analysis != nil {
      analysis!.push(move)
      return try await showAnalysis()
    }
    if !canStart, game.moves.isEmpty { return offer() }
    let mine = Phrases.move(move, in: position)
    push(move)
    if let over = result { return say("\(mine). \(over)") }
    do {
      let text = "\(mine). \(try await engineMove())"
      if game.moves.count > 2, let clock { self.clock?.player += Double(clock.control.increment) }
      await updateDetails()
      return say(text, speaksDetails: true)
    } catch {
      // Hamle tahtada yarım kalmasın: sıra yeniden oyuncuya geçer.
      game.pop()
      throw error
    }
  }

  private func engineMove() async throws -> String {
    let l = Self.levels[level - 1]
    // Stockfish kendi süresini de bitirmesin.
    let limit = clock.map { max(20, Int($0.engine * 1000 / 20)) } ?? .max
    let started = Date()
    let found = try await engine.search(
      moves: game.moves.map(\.uci), skill: l.skill, depth: l.depth,
      milliseconds: min(l.milliseconds, limit), lines: 1)
    guard let move = Move(uci: found.bestMove), game.position.legalMoves.contains(move) else {
      throw EngineError.badMove(found.bestMove)
    }
    if game.moves.count >= 2, let clock {
      let used = Date().timeIntervalSince(started)
      self.clock?.engine = max(1, clock.engine - used) + Double(clock.control.increment)
    }
    let text = "Rakip: \(Phrases.move(move, in: game.position))."
    push(move)
    return result.map { "\(text) \($0)" } ?? text
  }

  /// Seçilen bilgileri oyunun son konumu için yeniler. Bulunamayan bilgi oyunu durdurmaz.
  private func updateDetails() async {
    details = []
    guard result == nil, analysis == nil, !game.moves.isEmpty else { return }
    let wantsMoves = preferences.bestMoves != .off
    if preferences.score != .off || wantsMoves {
      let lines =
        (try? await analyse(
          milliseconds: wantsMoves ? 1000 : 500, lines: wantsMoves ? preferences.bestCount : 1).lines) ?? []
      if let best = lines.first { details.append(("Puan: \(score(best)).", preferences.score, true)) }
      if wantsMoves, let text = try? bestMovesText(lines) {
        details.append((text, preferences.bestMoves, true))
      }
    }
    if let opening = Opening.find(in: Array(game.shownPositions)) {
      // Açılışın adı yazıda durur, yalnız değişince söylenir.
      details.append(("Açılış: \(opening.name).", preferences.opening, opening.name != openingName))
      openingName = opening.name
    }
  }

  // MARK: Yeni oyun

  /// Eksik ayarları sorar, hepsi tamamsa oyunu başlatır.
  private func prepare(_ setup: Setup) async throws -> Reply {
    if !canStart { return offer() }
    analysis = nil
    if setup.side == nil {
      pending = .askSide(setup)
      return say("Beyaz mı, siyah mı, rastgele mi?", question: true)
    }
    if setup.level == nil {
      pending = .askLevel(setup)
      return say("Kaçıncı seviye? Bir en kolay, sekiz en zor.", question: true)
    }
    switch setup.side! {
    case .white: player = .white
    case .black: player = .black
    case .random: player = Bool.random() ? .white : .black
    }
    level = setup.level!
    switch setup.clock {
    case .timed(let control): clock = Clock(control)
    case .untimed: clock = nil
    case nil: clock = clock.map { Clock($0.control) }
    }
    game = Board()
    result = nil
    details = []
    openingName = nil
    var intro = "Yeni oyun, seviye \(level), \(Phrases.name(player)) sensin."
    if let control = clock?.control {
      intro += " Süre \(control.minutes) dakika"
      intro += control.increment > 0 ? ", hamle başına \(control.increment) saniye ek." : "."
    }
    let started = GameChoice(side: setup.side!, level: level, clock: clock?.control)
    if player == .white { return say("\(intro) Hamleni söyle.", started: started) }
    let first = try await engineMove()
    await updateDetails()
    return say("\(intro) \(first)", speaksDetails: true, started: started)
  }

  // MARK: Analiz

  /// "3. hamle, siyah: At Fatsa altı. +0,2."
  private func showAnalysis(intro: String = "") async throws -> Reply {
    guard let board = analysis else { return say("Analiz kapalı.") }
    var parts = intro.isEmpty ? [] : [intro]
    if board.index == 0 {
      parts.append("Başlangıç konumu.")
    } else {
      let before = board.positions[board.index - 1]
      parts.append(
        "\(before.fullmove). hamle, \(Phrases.name(before.turn)): "
          + "\(Phrases.move(board.moves[board.index - 1], in: before)).")
    }
    if board.position.legalMoves.isEmpty {
      if !board.position.isCheck { parts.append("Pat.") }
    } else if let line = try await analyse(milliseconds: 400).lines.first {
      parts.append(Phrases.capitalized(score(line)) + ".")
    }
    return say(parts.joined(separator: " "))
  }

  private func move(to index: Int) async throws -> Reply {
    guard let board = analysis else {
      return say("İleri geri gitmek için önce analiz de.")
    }
    if index < 0 && board.index == 0 { return say("Zaten baştasın.") }
    if index > board.moves.count && board.index == board.moves.count {
      return say("Zaten sondasın.")
    }
    analysis!.index = min(max(index, 0), board.moves.count)
    return try await showAnalysis()
  }

  // MARK: Komutlar

  private func run(_ command: Command) async throws -> Reply {
    switch command {
    case .newGame(let level, let side, let clock):
      let setup = Setup(side: side, level: level, clock: clock)
      if canStart, !game.moves.isEmpty, result == nil {
        pending = .confirmNew(setup)
        return say("Bu oyun bitecek. Yeni oyuna başlayayım mı?", question: true)
      }
      return try await prepare(setup)
    case .side(let side):
      return try await run(.newGame(level: nil, side: side, clock: nil))
    case .analysis:
      if analysis != nil { return try await showAnalysis() }
      analysis = game
      return try await showAnalysis(
        intro: "Analiz. Geri, ileri, başa dön ya da on ikinci hamleye git de; "
          + "iki taraf için de hamle söyleyebilirsin. Çıkmak için oyuna dön de.")
    case .leaveAnalysis:
      if analysis == nil { return say(over ?? turnText()) }
      analysis = nil
      return say("Oyuna döndün. \(over ?? turnText())")
    case .step(let count):
      return try await move(to: board.index + count)
    case .goToStart:
      return try await move(to: analysis?.index == 0 ? -1 : 0)
    case .goToEnd:
      return try await move(to: board.moves.count)
    case .goToMove(let number):
      return try await move(to: number * 2 - 1)
    case .opening:
      guard let opening = Opening.find(in: Array(board.shownPositions)) else {
        return say("Bu konum için bilinen bir açılış adı yok.")
      }
      return say("Açılış: \(opening.name).")
    case .clock:
      return say(clockText())
    case .setLevel(let value):
      level = value
      return say("Seviye \(value).")
    case .bestMoves(let count):
      if position.legalMoves.isEmpty { return say(over ?? "Bu konumda hamle yok.") }
      let found = try await analyse(milliseconds: 1500, lines: count).lines
      return say(try bestMovesText(found))
    case .evaluate:
      if position.legalMoves.isEmpty { return say(over ?? "Bu konumda hamle yok.") }
      guard let line = try await analyse(milliseconds: 1000).lines.first else {
        throw EngineError.timeout
      }
      return say(Phrases.capitalized(score(line)) + ".")
    case .squareInfo(let square):
      guard let p = position[square] else { return say("\(Phrases.square(square)) boş.") }
      return say("\(Phrases.square(square)): \(Phrases.name(p.side)) \(Phrases.name(p.kind)).")
    case .pieces(let side, let kind):
      return say(Phrases.pieces(of: side, in: position, only: kind))
    case .whereIs(let kind, let mine):
      let sides = mine.map { [$0 ? player : player.other] } ?? [player, player.other]
      return say(
        sides.map { Phrases.pieces(of: $0, in: position, only: kind) }.joined(separator: " "))
    case .readBoard:
      return say(
        Phrases.pieces(of: .white, in: position) + " " + Phrases.pieces(of: .black, in: position)
          + " " + turnText())
    case .lastMove:
      guard let last = board.shownMoves.last else { return say("Henüz hamle yapılmadı.") }
      let before = board.positions[board.index - 1]
      return say("\(Phrases.capitalized(who(before.turn))): \(Phrases.move(last, in: before)).")
    case .history:
      if board.index == 0 { return say("Henüz hamle yapılmadı.") }
      let texts = board.shownMoves.indices.suffix(5).map { i in
        "\(who(board.positions[i].turn)) \(Phrases.move(board.moves[i], in: board.positions[i]))"
      }
      return say("Son hamleler: \(texts.joined(separator: ". ")).")
    case .takeBack:
      if analysis != nil { return try await move(to: board.index - 1) }
      return await takeBack()
    case .whoseTurn:
      return say(over ?? turnText())
    case .repeatLast:
      return reply(lastText)
    case .resign:
      if analysis != nil { return try await run(.leaveAnalysis) }
      if let over { return say(over) }
      if game.moves.isEmpty { return say("Oyun henüz başlamadı.") }
      pending = .confirmResign
      return say("Oyunu bitireyim mi?", question: true)
    case .review:
      return try await review()
    case .help:
      return say(
        "Hamle için taşı ve kareyi söyle: At Fatsa üç, Edirne dört, kısa rok. "
          + "Sütunlar: Ankara, Bolu, Ceyhan, Denizli, Edirne, Fatsa, Giresun, Hatay. "
          + "Şunları da sorabilirsin: en iyi üç hamle, en iyi beş hamle, kim önde, Bolu dörtte ne var, atlarım nerede, "
          + "tahtayı oku, beyaz taşlar, son hamle, tekrar söyle, geri al, hangi açılış, ne kadar sürem kaldı, hatalarım, analiz. "
          + "Yeni oyun için: yeni oyun, seviye beş, siyah benim, on dakika artı beş saniye. Oyunu bırakmak için: oyunu bitir. "
          + "Puanda artı beyazın, eksi siyahın önde olduğunu gösterir.")
    case .yes, .no, .same:
      return say("Sana bir şey sormamıştım. \(over ?? turnText())")
    }
  }

  private func bestMovesText(_ lines: [Line]) throws -> String {
    let texts = try lines.map { line in
      guard let move = Move(uci: line.move), position.legalMoves.contains(move) else {
        throw EngineError.badMove(line.move)
      }
      return "\(Phrases.move(move, in: position)), \(score(line))"
    }
    if texts.isEmpty { throw EngineError.timeout }
    if texts.count == 1 { return "En iyi hamle: \(texts[0])." }
    return "En iyi \(texts.count) hamle. "
      + texts.enumerated().map { "\($0 + 1): \($1)." }.joined(separator: " ")
  }

  /// Analizde "sen" ve "rakip" yerine renk söylenir.
  private func who(_ side: Side) -> String {
    analysis != nil ? Phrases.name(side) : side == player ? "sen" : "rakip"
  }

  private func turnText() -> String {
    if analysis != nil {
      return "Sıra \(position.turn == .white ? "beyazda" : "siyahta")."
        + (position.isCheck ? " Şah tehdit altında." : "")
    }
    return "Sıra \(position.turn == player ? "sende" : "rakipte")."
      + (position.isCheck ? " Şah altındasın." : "")
  }

  private func takeBack() async -> Reply {
    guard game.moves.count >= (player == .white ? 1 : 2) else {
      return say("Geri alınacak hamle yok.")
    }
    // Süresi biten oyun hamle geri alınarak sürdürülemez.
    if let clock, clock.player <= 0 { return say(over ?? turnText()) }
    // Sıra yeniden oyuncuya gelene kadar: bir ya da iki yarım hamle.
    repeat { game.pop() } while game.position.turn != player
    result = nil
    let last = game.moves.last.map { m in
      " Rakibin son hamlesi: \(Phrases.move(m, in: game.positions[game.index - 1]))."
    }
    await updateDetails()
    return say("Hamleni geri aldım.\(last ?? "") Sıra sende.")
  }

  private func analyse(milliseconds: Int, _ line: ArraySlice<Move>? = nil, lines: Int = 1)
    async throws -> EngineResult
  {
    try await engine.search(
      moves: (line ?? board.shownMoves).map(\.uci), skill: 20, depth: nil,
      milliseconds: milliseconds, lines: lines)
  }

  /// Lichess'teki gibi hep beyazın gözünden: "+1,2" beyaz, "−1,2" siyah önde.
  private func score(_ line: Line) -> String {
    let sign = position.turn == .white ? 1 : -1
    if let mate = line.mate {
      return "\(Phrases.name(mate * sign > 0 ? .white : .black)) \(abs(mate)) hamlede mat ediyor"
    }
    return Phrases.score((line.centipawns ?? 0) * sign)
  }

  // MARK: Oyun sonu yorumu

  /// Sırası gelenin kazanma olasılığı, 0...100. Lichess'in formülü.
  static func winChance(_ r: EngineResult) -> Double {
    if let mate = r.mate { return mate > 0 ? 100 : 0 }
    return 100 / (1 + exp(-0.00368208 * Double(r.centipawns ?? 0)))
  }

  private func review() async throws -> Reply {
    let (moves, positions) = (game.moves, game.positions)
    let mine = moves.indices.filter { positions[$0].turn == player }
    guard !mine.isEmpty else { return say("Henüz hamle yapmadın.") }
    await announce?("Oyunu inceliyorum, biraz bekle.")
    var mistakes: [(index: Int, drop: Double, best: Move)] = []
    for i in mine {
      let before = try await analyse(milliseconds: 200, moves[..<i])
      guard let best = Move(uci: before.bestMove), best != moves[i] else { continue }
      let after: Double
      if positions[i + 1].legalMoves.isEmpty {
        after = positions[i + 1].isCheck ? 100 : 50
      } else {
        after = 100 - Self.winChance(try await analyse(milliseconds: 200, moves[...i]))
      }
      let drop = Self.winChance(before) - after
      if drop >= 5 { mistakes.append((i, drop, best)) }
    }
    guard !mistakes.isEmpty else { return say("Belirgin bir hatanı bulmadım.") }
    let worst = mistakes.sorted { $0.drop > $1.drop }.prefix(3).sorted { $0.index < $1.index }
    let texts = worst.map { m in
      "\(positions[m.index].fullmove). hamlede \(Phrases.move(moves[m.index], in: positions[m.index])) "
        + "\(m.drop >= 15 ? "ciddi bir hataydı" : m.drop >= 10 ? "hataydı" : "zayıf bir hamleydi"). "
        + "Daha iyisi: \(Phrases.move(m.best, in: positions[m.index]))."
    }
    let intro =
      mistakes.count > 3
      ? "\(mistakes.count) hatalı hamle buldum, en önemli üçü şunlar."
      : "\(mistakes.count) hatalı hamle buldum."
    return say("\(intro) \(texts.joined(separator: " "))")
  }

  // MARK: Yanıt

  private func say(
    _ text: String, question: Bool = false, speaksDetails: Bool = false, started: GameChoice? = nil
  ) -> Reply {
    lastText = text
    var r = reply(text, question: question)
    if speaksDetails, result == nil {
      r.spokenDetails = details.filter { $0.isNew && $0.delivery.isSpoken }.map(\.text)
    }
    r.started = started
    return r
  }

  private func reply(_ text: String, question: Bool = false, unclear: Bool = false) -> Reply {
    // Bilgiler oyunun son konumunundur; analizde ya da biten oyunda eskimiş olur.
    let shown = analysis == nil && result == nil ? details.filter(\.delivery.isShown) : []
    var finished: FinishedGame?
    if let result, !isEndTold, !game.moves.isEmpty {
      isEndTold = true
      finished = FinishedGame(
        side: player, level: level, moves: game.moves.map(\.uci), result: result)
    }
    return Reply(
      text: text, position: position, lastMove: board.shownMoves.last, isQuestion: question,
      isAnalysis: analysis != nil, isUnclear: unclear, level: level,
      shownDetails: shown.map(\.text), spokenDetails: [], finished: finished)
  }
}

public enum EngineError: Error, Equatable {
  case badMove(String)
  case timeout
}
