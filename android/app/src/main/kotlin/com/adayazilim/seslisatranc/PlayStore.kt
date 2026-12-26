package com.adayazilim.seslisatranc

import android.app.Activity
import android.content.Context
import android.os.Handler
import android.os.Looper
import com.android.billingclient.api.AcknowledgePurchaseParams
import com.android.billingclient.api.BillingClient
import com.android.billingclient.api.BillingClient.BillingResponseCode
import com.android.billingclient.api.BillingClient.ProductType
import com.android.billingclient.api.BillingClientStateListener
import com.android.billingclient.api.BillingFlowParams
import com.android.billingclient.api.BillingResult
import com.android.billingclient.api.PendingPurchasesParams
import com.android.billingclient.api.ProductDetails
import com.android.billingclient.api.Purchase
import com.android.billingclient.api.QueryProductDetailsParams
import com.android.billingclient.api.QueryPurchasesParams

/** Google Play aboneliği. Play'in yanıtları başka iş parçacığında gelir, hepsi ana iş parçacığına taşınır. */
class PlayStore(context: Context, private val settings: Settings) : Store {
    override var state = Store.State.UNKNOWN
        private set
    override var offer: Offer? = null
        private set
    override var onChange: () -> Unit = {}

    private val main = Handler(Looper.getMainLooper())
    private var product: ProductDetails? = null
    private var offerToken: String? = null
    private var bought: ((String?) -> Unit)? = null

    private val client = BillingClient.newBuilder(context.applicationContext)
        .setListener { result, purchases -> main.post { purchased(result, purchases.orEmpty()) } }
        .enablePendingPurchases(PendingPurchasesParams.newBuilder().enableOneTimeProducts().build())
        .enableAutoServiceReconnection()
        .build()

    init {
        refresh()
    }

    override fun refresh(done: (Boolean?) -> Unit) = connected { isConnected ->
        if (!isConnected) {
            unreachable()
            done(null)
            return@connected
        }
        askPrice()
        val question = QueryPurchasesParams.newBuilder().setProductType(ProductType.SUBS).build()
        client.queryPurchasesAsync(question) { result, purchases ->
            main.post {
                if (result.responseCode == BillingResponseCode.OK) {
                    accept(purchases)
                    done(state == Store.State.ACTIVE)
                } else {
                    unreachable()
                    done(null)
                }
            }
        }
    }

    private fun connected(action: (Boolean) -> Unit) {
        if (client.isReady) return action(true)
        client.startConnection(object : BillingClientStateListener {
            private var hasAnswered = false

            override fun onBillingSetupFinished(result: BillingResult) = answer(result.responseCode == BillingResponseCode.OK)
            override fun onBillingServiceDisconnected() = answer(false)

            private fun answer(isConnected: Boolean) {
                main.post {
                    if (!hasAnswered) {
                        hasAnswered = true
                        action(isConnected)
                    }
                }
            }
        })
    }

    private fun askPrice() {
        val question = QueryProductDetailsParams.newBuilder().setProductList(
            listOf(
                QueryProductDetailsParams.Product.newBuilder()
                    .setProductId(PRODUCT).setProductType(ProductType.SUBS).build(),
            ),
        ).build()
        client.queryProductDetailsAsync(question) { _, found ->
            main.post { found.productDetailsList.firstOrNull()?.let(::read) }
        }
    }

    /** Play yalnız kişinin hakkı olan teklifleri verir: ücretsiz dönemi olan varsa o, yoksa düz fiyat. */
    private fun read(details: ProductDetails) {
        val offers = details.subscriptionOfferDetails.orEmpty()
        fun free(o: ProductDetails.SubscriptionOfferDetails) =
            o.pricingPhases.pricingPhaseList.firstOrNull { it.priceAmountMicros == 0L }
        val best = offers.firstOrNull { free(it) != null } ?: offers.firstOrNull() ?: return
        val price = best.pricingPhases.pricingPhaseList.last()
        product = details
        offerToken = best.offerToken
        offer = Offer(price.formattedPrice, price.billingPeriod, free(best)?.billingPeriod)
        onChange()
    }

    private fun accept(purchases: List<Purchase>) {
        val mine = purchases.filter { PRODUCT in it.products && it.purchaseState == Purchase.PurchaseState.PURCHASED }
        // Üç gün içinde onaylanmayan satın almayı Play geri öder.
        for (purchase in mine) if (!purchase.isAcknowledged) {
            client.acknowledgePurchase(
                AcknowledgePurchaseParams.newBuilder().setPurchaseToken(purchase.purchaseToken).build(),
            ) {}
        }
        settings.wasSubscribed = mine.isNotEmpty()
        state = if (mine.isEmpty()) Store.State.NONE else Store.State.ACTIVE
        onChange()
    }

    private fun unreachable() {
        state = if (settings.wasSubscribed) Store.State.ACTIVE else Store.State.NONE
        onChange()
    }

    override fun buy(activity: Activity, done: (String?) -> Unit) {
        val product = product
        val token = offerToken
        if (product == null || token == null) {
            refresh()
            return done(UNREACHABLE)
        }
        bought = done
        val order = BillingFlowParams.newBuilder().setProductDetailsParamsList(
            listOf(
                BillingFlowParams.ProductDetailsParams.newBuilder()
                    .setProductDetails(product).setOfferToken(token).build(),
            ),
        ).build()
        val result = client.launchBillingFlow(activity, order)
        if (result.responseCode != BillingResponseCode.OK) purchased(result, emptyList())
    }

    private fun purchased(result: BillingResult, purchases: List<Purchase>) {
        val done = bought ?: {}
        bought = null
        when (result.responseCode) {
            BillingResponseCode.OK -> {
                val isPending = purchases.any { it.purchaseState == Purchase.PurchaseState.PENDING }
                if (!isPending) accept(purchases)
                done(if (isPending) "Ödemen onay bekliyor. Onaylanınca abonelik kendiliğinden açılır." else STARTED)
            }
            BillingResponseCode.USER_CANCELED -> done(null)
            BillingResponseCode.ITEM_ALREADY_OWNED -> refresh { done(if (it == true) STARTED else UNREACHABLE) }
            else -> done(UNREACHABLE)
        }
    }

    companion object {
        /** Play Console'da açılacak aboneliğin kimliği. */
        const val PRODUCT = "aylik"
        const val STARTED = "Aboneliğin açık. Artık oynayabilirsin."
        const val UNREACHABLE = "Google Play'e şu an ulaşılamadı. İnternetini denetleyip yeniden dene."
    }
}
