/// Konumdan açılış adını bulur. Adlar Lichess'in açık listesinden, aileleri Türkçedir.
public struct Opening: Equatable, Sendable {
  /// "Sicilya Savunması"
  public let family: String
  /// "Sicilya Savunması, Ejderha Varyantı"
  public let name: String

  private static let byPosition: [String: Opening] = {
    var found: [String: Opening] = [:]
    for line in openingData.split(separator: "\n") {
      let parts = line.split(separator: "\t").map(String.init)
      if parts.count == 3 { found[parts[0]] = Opening(family: parts[1], name: parts[2]) }
    }
    return found
  }()

  /// Adı olan son konumunki: açılıştan çıkılınca ad kalır.
  public static func find(in positions: [Position]) -> Opening? {
    positions.prefix(41).lazy.reversed().compactMap { byPosition[$0.placementKey] }.first
  }
}
