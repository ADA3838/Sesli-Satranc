import Foundation
import SatrancCekirdek

enum SpeechSpeed: String, CaseIterable {
  case verySlow, slow, normal, fast, veryFast

  var title: String {
    switch self {
    case .verySlow: return "Çok yavaş"
    case .slow: return "Yavaş"
    case .normal: return "Normal"
    case .fast: return "Hızlı"
    case .veryFast: return "Çok hızlı"
    }
  }

  /// AVSpeechUtterance.rate; 0.5 sistemin olağan hızıdır.
  var rate: Float {
    switch self {
    case .verySlow: return 0.4
    case .slow: return 0.45
    case .normal: return 0.5
    case .fast: return 0.55
    case .veryFast: return 0.6
    }
  }
}

/// Ayarlar ekranındaki seçimler ve uygulamanın hatırladıkları.
@MainActor
final class AppSettings: ObservableObject {
  static let shared = AppSettings()
  private let defaults = UserDefaults.standard

  @Published var speed: SpeechSpeed { didSet { defaults.set(speed.rawValue, forKey: "hiz") } }
  /// Mikrofon açıldı, kapandı, anlaşılmadı sesleri.
  @Published var hasSignals: Bool { didSet { defaults.set(hasSignals, forKey: "isaretSesleri") } }
  @Published var hasVibration: Bool { didSet { defaults.set(hasVibration, forKey: "titresim") } }
  @Published var hasSeenIntro: Bool { didSet { defaults.set(hasSeenIntro, forKey: "tanitimGoruldu") } }

  var savedGame: SavedGame? {
    get { defaults.string(forKey: "yarimOyun").flatMap(SavedGame.init(encoded:)) }
    set { defaults.set(newValue?.encoded, forKey: "yarimOyun") }
  }

  private init() {
    speed = defaults.string(forKey: "hiz").flatMap(SpeechSpeed.init(rawValue:)) ?? .normal
    hasSignals = defaults.object(forKey: "isaretSesleri") as? Bool ?? true
    hasVibration = defaults.object(forKey: "titresim") as? Bool ?? true
    hasSeenIntro = defaults.bool(forKey: "tanitimGoruldu")
  }
}
