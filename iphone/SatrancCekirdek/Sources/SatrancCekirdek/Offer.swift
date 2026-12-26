import Foundation

/// Mağazanın verdiği fiyat. trial: ücretsiz dönem, hak yoksa nil.
public struct Offer: Equatable, Sendable {
  public enum Unit: Sendable { case day, week, month, year }
  public struct Period: Equatable, Sendable {
    public var count: Int
    public var unit: Unit
    public init(_ count: Int, _ unit: Unit) {
      self.count = count
      self.unit = unit
    }

    /// "1 ay", "14 gün"
    var length: String {
      switch unit {
      case .day: return "\(count) gün"
      case .week: return "\(count * 7) gün"
      case .month: return "\(count) ay"
      case .year: return "\(count) yıl"
      }
    }
    /// "İlk ay", "İlk 14 gün"
    var first: String { "İlk " + (length.hasPrefix("1 ") ? String(length.dropFirst(2)) : length) }
  }

  public var price: String
  public var period: Period
  public var trial: Period?

  public init(price: String, period: Period, trial: Period?) {
    self.price = price
    self.period = period
    self.trial = trial
  }

  /// "İlk ay ücretsiz. Sonra ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir."
  public var sentence: String {
    let every: String
    switch (period.count, period.unit) {
    case (1, .month): every = "ayda"
    case (1, .year): every = "yılda"
    case (1, .week): every = "haftada"
    default: every = "her \(period.length) için"
    }
    let cost = "\(every) \(Self.readable(price)), iptal etmezsen kendiliğinden yenilenir."
    return trial.map { "\($0.first) ücretsiz. Sonra \(cost)" } ?? "Ücreti \(cost)"
  }

  public var buttonTitle: String { trial.map { "\($0.first) ücretsiz dene" } ?? "Aboneliği başlat" }

  /// "₺49,99" sesle okunabilsin diye "49,99 TL" olur.
  public static func readable(_ price: String) -> String {
    guard price.contains("₺") else { return price }
    return price.replacingOccurrences(of: "₺", with: "").trimmingCharacters(in: .whitespaces) + " TL"
  }
}
