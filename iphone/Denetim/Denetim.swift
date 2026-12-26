import StoreKitTest
import XCTest

/// Mağaza derlemesini (Release) simülatörde baştan sona dener; `denetle.sh` çalıştırır.
/// Satın alma `Abonelik.storekit` dosyasıyla yapılır: gerçek mağaza, hesap ve para yoktur.
@MainActor
final class Denetim: XCTestCase {
  private var app: XCUIApplication!
  /// Uygulama başka bir süreçte çalışır; bu oturum ona geçmezse şemadaki Abonelik.storekit geçerlidir.
  private var shop: SKTestSession!

  override func setUp() async throws {
    continueAfterFailure = false
    shop = try SKTestSession(configurationFileNamed: "Abonelik")
    shop.resetToDefaultState()
    shop.clearTransactions()
    shop.disableDialogs = true
    app = XCUIApplication()
  }

  private func launch(seenIntro: Bool) {
    // Bağımsız değişkenler saklanan ayarların önüne geçer: önceki denemeden iz kalmaz.
    app.launchArguments = [
      "-tanitimGoruldu", seenIntro ? "YES" : "NO", "-yarimOyun", "", "-hiz", "veryFast",
    ]
    app.launch()
  }

  private func text(containing part: String) -> XCUIElement {
    app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", part)).firstMatch
  }

  private func button(startingWith part: String) -> XCUIElement {
    app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", part)).firstMatch
  }

  private func see(_ part: String, within seconds: Double = 30, line: UInt = #line) {
    XCTAssertTrue(text(containing: part).waitForExistence(timeout: seconds), part, line: line)
  }

  /// Hamle kutusuna yazıp gönderir; uygulama düşünürken gönderilen söz kaybolacağı için önce hazır olması beklenir.
  private func say(_ words: String, expecting answer: String, line: UInt = #line) {
    XCTAssertTrue(app.buttons["Konuş"].waitForExistence(timeout: 30), "hazır değil", line: line)
    let field = app.textFields.firstMatch
    if !field.isHittable { app.swipeUp() }
    field.tap()
    field.typeText(words + "\n")
    see(answer, line: line)
  }

  private func openSubscription() {
    app.swipeDown()
    let help = button(startingWith: "İlk ay ücretsiz dene")
    XCTAssertTrue(help.waitForExistence(timeout: 20), "abonelik düğmesi yok")
    help.tap()
    see("İlk ay ücretsiz. Sonra ayda 49,99 TL, iptal etmezsen kendiliğinden yenilenir.")
  }

  /// İlk açılış: tanıtım, izin pencereleri, sonra oyun ekranı. İzin verilmese de sona varılmalı.
  func testFirstStart() {
    launch(seenIntro: false)
    let phone = XCUIApplication(bundleIdentifier: "com.apple.springboard")
    XCTAssertTrue(app.buttons["Devam"].waitForExistence(timeout: 20))
    for _ in 0..<12 where !app.buttons["Başla"].exists {
      if phone.alerts.firstMatch.exists {
        phone.alerts.buttons.element(boundBy: phone.alerts.buttons.count - 1).tap()
      } else if app.buttons["Devam"].isEnabled {
        app.buttons["Devam"].tap()
      }
      _ = app.buttons["Başla"].waitForExistence(timeout: 2)
    }
    app.buttons["Başla"].tap()
    XCTAssertTrue(app.buttons["Konuş"].waitForExistence(timeout: 30))
    see("Yeni oyun için abonelik gerekiyor.")
  }

  /// Aboneliksiz oyun başlamaz; ücret önce söylenir; deneme başlayınca oynanır; abonelik bitince yeni oyun başlamaz.
  func testSubscription() throws {
    launch(seenIntro: true)
    see("Yeni oyun için abonelik gerekiyor.")
    openSubscription()
    // Ekrandaki düğmenin adında ücret de vardır; arkadaki oyun ekranınınkinde yoktur.
    button(startingWith: "İlk ay ücretsiz dene. İlk ay ücretsiz. Sonra ayda 49,99 TL").tap()
    see("Aboneliğin açık")
    XCTAssertEqual(shop.allTransactions().count, 1)
    button(startingWith: "Kapat").tap()

    see("Beyaz mı, siyah mı")
    say("beyaz", expecting: "Kaçıncı seviye?")
    say("bir", expecting: "Yeni oyun, seviye 1, beyaz sensin.")
    say("Edirne dört", expecting: "Rakip:")

    app.terminate()
    launch(seenIntro: true)
    see("Beyaz mı, siyah mı")

    try shop.expireSubscription(productIdentifier: "com.adayazilim.seslisatranc.aylik")
    app.terminate()
    launch(seenIntro: true)
    see("Yeni oyun için abonelik gerekiyor.")
    // Denemesini kullanmış kişiye yeniden "ücretsiz" denmez.
    XCTAssertTrue(button(startingWith: "Aboneliği başlat").waitForExistence(timeout: 20))
  }

  /// Apple'ın erişilebilirlik denetimi. VoiceOver'ın kendisi simülatörde yoktur; bu, onun okuyacağı adları denetler.
  func testAccessibility() throws {
    guard #available(iOS 17, *) else { return }
    launch(seenIntro: true)
    see("Yeni oyun için abonelik gerekiyor.")
    try audit("oyun")
    for page in ["Oyunlarım", "Nasıl oynanır", "Ayarlar", "Menü"] {
      let open = app.buttons[page]
      if !open.isHittable { app.swipeUp() }
      open.tap()
      let close = button(startingWith: "Kapat")
      XCTAssertTrue(close.waitForExistence(timeout: 10), page)
      try audit(page)
      close.tap()
      XCTAssertTrue(open.waitForExistence(timeout: 10), page)
    }
  }

  @available(iOS 17, *)
  private func audit(_ page: String) throws {
    try app.performAccessibilityAudit(for: [
      .sufficientElementDescription, .hitRegion, .elementDetection, .trait, .dynamicType,
    ]) { issue in
      // Bulunan her sorun raporda görünsün, ilkinde durulmasın.
      let name = issue.element?.label ?? "adsız öğe"
      print("ERISILEBILIRLIK \(page) | \(name) | \(issue.compactDescription)")
      // Yalnız adsız öğe denetimi durdurur; ötekilere gözle bakılır.
      return issue.auditType != .sufficientElementDescription
    }
  }
}
