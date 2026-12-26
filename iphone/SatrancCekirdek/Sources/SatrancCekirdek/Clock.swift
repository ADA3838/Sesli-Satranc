import Foundation

public struct TimeControl: Equatable, Sendable {
  public var minutes: Int
  /// Her hamleden sonra eklenen saniye.
  public var increment: Int
  public init(minutes: Int, increment: Int = 0) {
    self.minutes = minutes
    self.increment = increment
  }
}

/// Süreli oyunun saati. Oyuncunun süresi yalnız uygulama susup sıra ondayken işler.
struct Clock {
  let control: TimeControl
  var player: TimeInterval
  var engine: TimeInterval
  private(set) var runningSince: Date?
  private var warned: Set<Int> = []

  /// player ve engine: yarım kalan oyunda saklanan kalan süreler.
  init(_ control: TimeControl, player: TimeInterval? = nil, engine: TimeInterval? = nil) {
    let full = TimeInterval(control.minutes * 60)
    self.control = control
    self.player = player ?? full
    self.engine = engine ?? full
    // Baştan bu kadar süresi olmayan oyunda uyarılmaz.
    warned = Set(Self.warnings.filter { TimeInterval($0) >= self.player })
  }

  static let warnings = [60, 30, 10]

  func left(at now: Date) -> TimeInterval {
    max(0, player - (runningSince.map { max(0, now.timeIntervalSince($0)) } ?? 0))
  }

  mutating func run(from now: Date) { if runningSince == nil { runningSince = now } }

  mutating func pause(at now: Date) {
    player = left(at: now)
    runningSince = nil
  }

  /// Geçilen son eşik; her biri bir kez döner.
  mutating func warning(at now: Date) -> Int? {
    let passed = Self.warnings.filter { left(at: now) <= TimeInterval($0) && !warned.contains($0) }
    warned.formUnion(passed)
    return passed.min()
  }
}
