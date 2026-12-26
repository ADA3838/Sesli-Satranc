/// Hamleden sonra gelen bir bilginin nasıl verileceği.
public enum Delivery: String, CaseIterable, Codable, Sendable {
  case off, text, voice, both

  public var isShown: Bool { self == .text || self == .both }
  public var isSpoken: Bool { self == .voice || self == .both }

  public var title: String {
    switch self {
    case .off: return "Kapalı"
    case .text: return "Yalnız yazı"
    case .voice: return "Yalnız ses"
    case .both: return "Yazı ve ses"
    }
  }
}

/// Yeni oyun ekranında seçilen, her hamleden sonra uygulanan ayarlar.
public struct Preferences: Equatable, Codable, Sendable {
  public var score = Delivery.off
  public var bestMoves = Delivery.off
  /// En iyi kaç hamle: 3 ya da 5
  public var bestCount = 3
  public var opening = Delivery.both
  /// Açıksa hamle oynanmadan önce "doğru mu?" diye sorulur.
  public var confirmsMoves = false
  public init() {}
}

/// Başlayan oyunun seçimleri; ekran bir sonraki oyunda bunları hazır getirir.
public struct GameChoice: Equatable, Sendable {
  public var side: SideChoice
  public var level: Int
  /// nil: süresiz
  public var clock: TimeControl?
}
