extension Turkish {
  /// Bu söz duyulduktan sonra mikrofon kaç saniye sessizlikte kendisi kapansın?
  /// Hamle anlaşıldıysa hemen; söz yarımsa ("At Fatsa") kişi bitirsin diye daha geç.
  public static func pauseBeforeClosing(
    after text: String, in position: Position, isAnswer: Bool
  ) -> Double {
    if case .legal(_, uncertain: false) = move(text, in: position) { return 0.5 }
    switch command(text) {
    case .yes, .no, .side, .same: return 0.5
    // "En iyi" ya da "yeni oyun" sözünün devamı gelebilir.
    case .some: return 1.2
    case nil: break
    }
    // Seviye sorusuna "dört" gibi yanıtlar
    if isAnswer, !numbers(in: text).isEmpty { return 0.7 }
    return 2
  }
}
