import Combine
import Foundation
import SatrancCekirdek
import StoreKit

/// App Store aboneliği. Geliştirme derlemesinde (Debug) mağaza yoktur, her şey açıktır.
@MainActor
final class Store: ObservableObject {
  enum State { case unknown, active, none }

  static let shared = Store()
  /// App Store Connect'te açılacak aboneliğin kimliği.
  static let productID = "com.adayazilim.seslisatranc.aylik"
  static let started = "Aboneliğin açık. Artık oynayabilirsin."
  static let unreachable =
    "App Store'a şu an ulaşılamadı. İnternetini denetleyip yeniden dene."

  @Published private(set) var state = State.unknown {
    didSet { if state != oldValue { onChange() } }
  }
  /// Mağazadan henüz alınamadıysa nil.
  @Published private(set) var offer: Offer?
  var onChange: () -> Void = {}

  private var product: Product?
  private var updates: Task<Void, Never>?

  private init() {}

  func start() {
    guard updates == nil else { return }
    #if DEBUG
      updates = Task {}
      state = .active
      offer = Offer(price: "₺49,99", period: .init(1, .month), trial: .init(1, .month))
    #else
      // Yenileme, iptal, başka cihazda satın alma: uygulama açıkken de öğrenilir.
      updates = Task { [weak self] in
        for await update in Transaction.updates {
          if case .verified(let transaction) = update { await transaction.finish() }
          await self?.refresh()
        }
      }
      Task {
        await refresh()
        await loadPrice()
      }
    #endif
  }

  /// Telefondaki kayıttan okunur, internetsiz de çalışır.
  func refresh() async {
    #if !DEBUG
      var isActive = false
      for await entitlement in Transaction.currentEntitlements {
        if case .verified(let transaction) = entitlement, transaction.productID == Self.productID,
          transaction.revocationDate == nil
        {
          isActive = true
        }
      }
      state = isActive ? .active : .none
    #endif
  }

  func loadPrice() async {
    #if !DEBUG
      guard let found = try? await Product.products(for: [Self.productID]).first,
        let subscription = found.subscription
      else { return }
      product = found
      var trial: Offer.Period?
      // Ücretsiz dönem yalnız hakkı olana söylenir.
      if let intro = subscription.introductoryOffer, intro.paymentMode == .freeTrial,
        await subscription.isEligibleForIntroOffer
      {
        trial = Self.period(intro.period, times: intro.periodCount)
      }
      offer = Offer(
        price: found.displayPrice, period: Self.period(subscription.subscriptionPeriod),
        trial: trial)
    #endif
  }

  private static func period(_ p: Product.SubscriptionPeriod, times: Int = 1) -> Offer.Period {
    let unit: Offer.Unit
    switch p.unit {
    case .day: unit = .day
    case .week: unit = .week
    case .year: unit = .year
    default: unit = .month
    }
    return Offer.Period(p.value * times, unit)
  }

  /// Apple'ın onay ekranını açar. Kişiye söylenecek sonucu döndürür; vazgeçildiyse nil.
  func buy() async -> String? {
    #if DEBUG
      return "Bu bir deneme sürümü, satın alma yok."
    #else
      guard let product else {
        await loadPrice()
        return Self.unreachable
      }
      do {
        switch try await product.purchase() {
        case .success(.verified(let transaction)):
          await transaction.finish()
          state = .active
          return Self.started
        case .success(.unverified):
          return "Apple bu satın almayı doğrulayamadı. Biraz sonra geri yükle düğmesini dene."
        case .pending:
          return "Satın alma onay bekliyor. Onaylanınca abonelik kendiliğinden açılır."
        case .userCancelled:
          return nil
        @unknown default:
          return nil
        }
      } catch {
        return Self.unreachable
      }
    #endif
  }

  func restore() async -> String {
    do {
      try await AppStore.sync()
    } catch {
      return Self.unreachable
    }
    await refresh()
    return state == .active
      ? Self.started : "Bu Apple hesabında açık bir abonelik bulunamadı."
  }
}
