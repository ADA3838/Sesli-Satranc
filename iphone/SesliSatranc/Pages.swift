import SatrancCekirdek
import StoreKit
import SwiftUI

enum Links {
  /// App Store Connect'in verdiği sayı, örneğin "1234567890"; boşsa puan verme düğmesi görünmez.
  static let appID = "6852560399"

  static var store: URL? { appID.isEmpty ? nil : URL(string: "https://apps.apple.com/app/id\(appID)") }
  static var review: URL? { store.flatMap { URL(string: $0.absoluteString + "?action=write-review") } }

  static var shareText: String {
    "Sesli Satranç: Stockfish'e karşı konuşarak satranç oyna. Görme engelli oyuncular için hazırlandı."
      + (store.map { " \($0.absoluteString)" } ?? "")
  }

  static var version: String {
    Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
  }

  static func openAppSettings() {
    if let url = URL(string: UIApplication.openSettingsURLString) { UIApplication.shared.open(url) }
  }
}

extension View {
  /// Kapat düğmesi olan ayrı bir ekran.
  func closable(
    _ dismiss: DismissAction, title: String = "Kapat",
    placement: ToolbarItemPlacement = .cancellationAction
  ) -> some View {
    modifier(CloseButton(title: title, placement: placement) { dismiss() })
  }
}

/// Üst çubuktaki yazılar iPhone'un büyük yazı ayarıyla büyümez; büyük yazıda düğme bu yüzden altta, geniş durur.
private struct CloseButton: ViewModifier {
  let title: String
  let placement: ToolbarItemPlacement
  let close: () -> Void
  @Environment(\.dynamicTypeSize) private var size

  func body(content: Content) -> some View {
    if size.isAccessibilitySize {
      content.safeAreaInset(edge: .bottom) {
        Button(action: close) { Text(title).font(.title2.bold()).frame(maxWidth: .infinity) }
          .buttonStyle(.borderedProminent)
          .controlSize(.large)
          .padding()
          .background(.bar)
      }
    } else {
      content.toolbar { ToolbarItem(placement: placement) { Button(title, action: close) } }
    }
  }
}

/// Yardım, gizlilik, koşullar ve hakkında: yalnız okunan ekranlar.
struct TextPage: View {
  let title: String
  let sections: [Texts.Section]
  /// Aynı metnin internetteki yeri.
  var address: String?

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 12) {
        ForEach(sections) { section in
          Text(section.title).font(.title2.bold()).padding(.top, 8)
            .accessibilityAddTraits(.isHeader)
          ForEach(section.lines, id: \.self) { Text($0).font(.body) }
        }
        if let url = address.flatMap({ URL(string: $0) }) {
          Link("İnternette aç", destination: url).buttonStyle(.bordered).controlSize(.large)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding()
    }
    .navigationTitle(title)
  }
}

struct HelpView: View {
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    NavigationStack {
      TextPage(title: "Nasıl oynanır", sections: Texts.help).closable(dismiss)
    }
  }
}

struct AboutView: View {
  var body: some View {
    List {
      ForEach(Texts.about) { section in
        Section(section.title) {
          ForEach(section.lines, id: \.self) { Text($0) }
        }
      }
      Section {
        Text("Sürüm \(Links.version)")
        if let url = URL(string: Texts.sourceURL) { Link("Kaynak kodunu aç", destination: url) }
        NavigationLink("GPLv3 lisansının tamamı (İngilizce)") { LicenceView() }
      }
    }
    .navigationTitle("Hakkında ve lisanslar")
  }
}

struct LicenceView: View {
  private let paragraphs: [String] = {
    guard let url = Bundle.main.url(forResource: "gpl3", withExtension: "txt"),
      let text = try? String(contentsOf: url, encoding: .utf8)
    else { return ["https://www.gnu.org/licenses/gpl-3.0.html"] }
    return text.components(separatedBy: "\n\n")
      .map { $0.split(whereSeparator: \.isWhitespace).joined(separator: " ") }
      .filter { !$0.isEmpty }
  }()

  var body: some View {
    ScrollView {
      LazyVStack(alignment: .leading, spacing: 12) {
        ForEach(paragraphs.indices, id: \.self) { Text(english(paragraphs[$0])) }
      }
      .padding()
    }
    .navigationTitle("GPLv3 lisansı")
  }

  /// VoiceOver İngilizce metni İngilizce sesle okusun.
  private func english(_ text: String) -> AttributedString {
    var marked = AttributedString(text)
    marked.languageIdentifier = "en"
    return marked
  }
}

/// Oyun dışındaki her şeyin listesi.
struct MenuView: View {
  @ObservedObject var model: AppModel
  @Environment(\.dismiss) private var dismiss
  @Environment(\.openURL) private var openURL
  @State private var isIntroShown = false
  @State private var hasNoMail = false

  var body: some View {
    NavigationStack {
      List {
        Section {
          NavigationLink("Abonelik") { SubscriptionPage(model: model) }
        }
        Section {
          ShareLink("Uygulamayı paylaş", item: Links.shareText)
          if let url = Links.review { Link("App Store'da puan ver", destination: url) }
          Button("Bize yaz", action: write)
          Button("Tanıtımı yeniden göster") { isIntroShown = true }
        }
        Section {
          NavigationLink("Gizlilik") {
            TextPage(title: "Gizlilik", sections: Texts.privacy, address: Texts.privacyURL)
          }
          NavigationLink("Abonelik koşulları") {
            TextPage(title: "Abonelik koşulları", sections: Texts.terms, address: Texts.termsURL)
          }
          NavigationLink("Hakkında ve lisanslar") { AboutView() }
        }
      }
      .navigationTitle("Menü")
      .closable(dismiss)
    }
    .fullScreenCover(isPresented: $isIntroShown) {
      IntroView(model: model) { isIntroShown = false }
    }
    .alert("E-posta uygulaması bulunamadı", isPresented: $hasNoMail) {
      Button("Adresi kopyala") { UIPasteboard.general.string = Texts.email }
      Button("Kapat", role: .cancel) {}
    } message: {
      Text("Adresimiz: \(Texts.email)")
    }
  }

  private func write() {
    var mail = URLComponents()
    mail.scheme = "mailto"
    mail.path = Texts.email
    let subject = "Sesli Satranç \(Links.version), iOS \(UIDevice.current.systemVersion)"
    mail.queryItems = [URLQueryItem(name: "subject", value: subject)]
    guard let url = mail.url else { return }
    openURL(url) { isOpened in if !isOpened { hasNoMail = true } }
  }
}

/// İlk açılıştaki tanıtım. VoiceOver açıksa sayfaları o okur; kapalıysa uygulama kendi sesiyle okur,
/// böylece ekranı görmeyen ve VoiceOver'ı açık olmayan kişi de duyar.
struct IntroView: View {
  @ObservedObject var model: AppModel
  let done: () -> Void
  @State private var at = 0
  @State private var isAsking = false
  @AccessibilityFocusState private var isTitleFocused: Bool

  private var page: Texts.Section { Texts.intro[at] }
  private var isLast: Bool { at == Texts.intro.count - 1 }

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 20) {
        Text(page.title).font(.largeTitle.bold())
          .accessibilityAddTraits(.isHeader)
          .accessibilityFocused($isTitleFocused)
        ForEach(page.lines, id: \.self) { Text($0).font(.title3) }
        Button(action: next) {
          Text(isLast ? "Başla" : "Devam").font(.title.bold())
            .frame(maxWidth: .infinity, minHeight: 72)
        }
        .buttonStyle(.borderedProminent)
        .disabled(isAsking)
        HStack {
          if at > 0 { Button("Önceki sayfa") { show(at - 1) } }
          if !UIAccessibility.isVoiceOverRunning { Button("Yeniden oku", action: read) }
        }
        .buttonStyle(.bordered)
        .controlSize(.large)
        Text("\(Texts.intro.count) sayfadan \(at + 1). sayfa").foregroundStyle(.secondary)
      }
      .padding()
    }
    .onAppear(perform: read)
    .onDisappear { model.stopReading() }
    .interactiveDismissDisabled()
  }

  private func read() {
    model.read(([page.title + "."] + page.lines).joined(separator: " "))
  }

  private func next() {
    model.stopReading()
    if isLast { return done() }
    // Sondan bir önceki sayfa izni anlatır. İzin verilmese de tanıtım sürer: hamle yazarak da oynanır.
    guard at == Texts.intro.count - 2 else { return show(at + 1) }
    isAsking = true
    Task {
      _ = await Voice.askPermission()
      isAsking = false
      show(at + 1)
    }
  }

  private func show(_ page: Int) {
    at = page
    isTitleFocused = true
    read()
  }
}

/// Aboneliğin ne açtığı, ücreti ve denemesi. Fiyat hep mağazadan gelir; satın almadan önce okunur.
struct SubscriptionPage: View {
  @ObservedObject var model: AppModel
  @ObservedObject private var store = Store.shared
  @State private var message = ""
  @State private var isBusy = false
  @State private var isManaging = false

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        if store.state == .active {
          Text("Aboneliğin açık, her şeyi kullanabilirsin.").font(.title3)
        } else {
          Text(
            "Abonelikle sekiz seviyede dilediğin kadar oynar, en iyi hamleleri, puanı ve hatalarını dinler, oyunlarını incelersin."
          ).font(.title3)
        }
        if !message.isEmpty { Text(message).font(.title3.bold()) }
        if store.state != .active {
          if let offer = store.offer {
            Text(offer.sentence).font(.title3)
            Text("Apple hesabından istediğin an iptal edebilirsin.").font(.title3)
            Button {
              run { await store.buy() ?? "Satın alma yapılmadı, senden ücret alınmadı." }
            } label: {
              Text(offer.buttonTitle).font(.title.bold()).frame(maxWidth: .infinity, minHeight: 72)
            }
            .buttonStyle(.borderedProminent)
            // Ücret düğmenin adında da söylenir: yalnız düğmeye gelen kişi de duyar.
            .accessibilityLabel("\(offer.buttonTitle). \(offer.sentence)")
          } else {
            Text("Fiyat App Store'dan alınıyor. Gelmezse internetini denetle.").font(.title3)
            Button("Fiyatı yeniden sor") { Task { await store.loadPrice() } }
          }
        }
        if !UIAccessibility.isVoiceOverRunning { Button("Yeniden oku", action: read) }
        Button("Daha önce abone oldum, geri yükle") { run { await store.restore() } }
        Button("Aboneliği yönet ya da iptal et") { isManaging = true }
        NavigationLink("Abonelik koşulları") {
          TextPage(title: "Abonelik koşulları", sections: Texts.terms, address: Texts.termsURL)
        }
        NavigationLink("Gizlilik") {
          TextPage(title: "Gizlilik", sections: Texts.privacy, address: Texts.privacyURL)
        }
      }
      .buttonStyle(.bordered)
      .controlSize(.large)
      .disabled(isBusy)
      .frame(maxWidth: .infinity, alignment: .leading)
      .padding()
    }
    .navigationTitle("Abonelik")
    .manageSubscriptionsSheet(isPresented: $isManaging)
    .task {
      await store.loadPrice()
      read()
    }
    .onDisappear { model.stopReading() }
  }

  private func read() {
    if store.state == .active { return model.read("Aboneliğin açık.") }
    model.read(
      "Abonelik. "
        + (store.offer.map { "\($0.sentence) İstediğin an iptal edebilirsin." } ?? "Fiyat alınıyor."))
  }

  private func run(_ action: @escaping () async -> String) {
    model.stopReading()
    isBusy = true
    Task {
      message = await action()
      isBusy = false
      if UIAccessibility.isVoiceOverRunning {
        UIAccessibility.post(notification: .announcement, argument: message)
      } else {
        model.read(message)
      }
    }
  }
}

struct SubscriptionView: View {
  @ObservedObject var model: AppModel
  @Environment(\.dismiss) private var dismiss

  var body: some View {
    NavigationStack { SubscriptionPage(model: model).closable(dismiss) }
  }
}

/// Seçilen ayar hemen geçerlidir, ayrıca kaydetmek gerekmez.
struct SettingsView: View {
  @ObservedObject var model: AppModel
  @ObservedObject private var settings = AppSettings.shared
  @State private var preferences: Preferences
  @State private var isAllowed = Voice.hasPermission
  @Environment(\.dismiss) private var dismiss
  @Environment(\.scenePhase) private var phase

  init(model: AppModel) {
    self.model = model
    _preferences = State(initialValue: model.choices.preferences)
  }

  var body: some View {
    NavigationStack {
      Form {
        Section("Ses") {
          AdjustablePicker(
            title: "Konuşma hızı", all: SpeechSpeed.allCases, name: \.title,
            selection: $settings.speed)
          Button("Sesi dinle") { model.sample("At Fatsa üç. Rakip: Piyon Edirne beş.") }
          Toggle("Mikrofon sesleri: açıldı, kapandı, anlaşılmadı", isOn: $settings.hasSignals)
          Toggle("Titreşim", isOn: $settings.hasVibration)
        }
        PreferenceSections(preferences: $preferences)
        Section("Mikrofon") {
          Text(
            isAllowed
              ? "Mikrofon ve konuşma tanıma izni açık."
              : "Mikrofon ya da konuşma tanıma izni kapalı. Hamleni yazarak oynayabilirsin.")
          Button("iPhone'un izin sayfasını aç") { Links.openAppSettings() }
        }
      }
      .navigationTitle("Ayarlar")
      .closable(dismiss)
    }
    .onChange(of: preferences) { model.setPreferences($0) }
    .onChange(of: phase) { if $0 == .active { isAllowed = Voice.hasPermission } }
    .onDisappear { model.stopReading() }
  }
}

/// "Her hamleden sonra" seçimleri; Yeni oyun ve Ayarlar ekranları kullanır.
struct PreferenceSections: View {
  @Binding var preferences: Preferences

  var body: some View {
    Section("Her hamleden sonra") {
      delivery("Artı eksi puanı", $preferences.score)
      delivery("En iyi hamleler", $preferences.bestMoves)
      if preferences.bestMoves != .off {
        Picker("Kaç hamle", selection: $preferences.bestCount) {
          ForEach([3, 5], id: \.self) { Text("En iyi \($0) hamle") }
        }
      }
      delivery("Açılış adı", $preferences.opening)
    }
    Section {
      Toggle("Hamlemi oynamadan önce sor", isOn: $preferences.confirmsMoves)
    }
  }

  private func delivery(_ title: String, _ selection: Binding<Delivery>) -> some View {
    AdjustablePicker(title: title, all: Delivery.allCases, name: \.title, selection: selection)
  }
}

/// Dokununca listesi açılır; VoiceOver'da satırda yukarı ya da aşağı kaydırılarak değişir.
struct AdjustablePicker<Value: Hashable>: View {
  let title: String
  let all: [Value]
  let name: (Value) -> String
  @Binding var selection: Value

  var body: some View {
    Picker(title, selection: $selection) {
      ForEach(all, id: \.self) { Text(name($0)) }
    }
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(title)
    .accessibilityValue(name(selection))
    .accessibilityAdjustableAction { direction in
      guard let at = all.firstIndex(of: selection) else { return }
      let next = at + (direction == .increment ? 1 : -1)
      if all.indices.contains(next) { selection = all[next] }
    }
  }
}
