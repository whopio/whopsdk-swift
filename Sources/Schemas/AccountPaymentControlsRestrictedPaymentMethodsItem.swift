import Foundation

/// Card brands and payment methods blocked at checkout for this account. Empty when none are blocked. The account cannot re-enable them itself.
public enum AccountPaymentControlsRestrictedPaymentMethodsItem: String, Codable, Hashable, CaseIterable, Sendable {
    case cardVisa = "card_visa"
    case cardMastercard = "card_mastercard"
    case cardAmericanExpress = "card_american_express"
    case cardDiscoverGlobalNetwork = "card_discover_global_network"
    case acssDebit = "acss_debit"
    case addi
    case affirm
    case afterpayClearpay = "afterpay_clearpay"
    case alipay
    case alipayhk
    case alma
    case alma3X = "alma_3x"
    case alma4X = "alma_4x"
    case amazonPay = "amazon_pay"
    case auBankTransfer = "au_bank_transfer"
    case auBecsDebit = "au_becs_debit"
    case bacsDebit = "bacs_debit"
    case bancolombia
    case bancontact
    case bankWire = "bank_wire"
    case billie
    case bizum
    case blik
    case boleto
    case breB = "bre_b"
    case caBankTransfer = "ca_bank_transfer"
    case capchasePay = "capchase_pay"
    case cardInstallmentsThree = "card_installments_three"
    case cardInstallmentsSix = "card_installments_six"
    case cardInstallmentsTwelve = "card_installments_twelve"
    case cashapp
    case claritypay
    case coinbase
    case crypto
    case cryptoSubscription = "crypto_subscription"
    case duitnowQr = "duitnow_qr"
    case efecty
    case eps
    case euBankTransfer = "eu_bank_transfer"
    case fpx
    case flexPay = "flex_pay"
    case gbBankTransfer = "gb_bank_transfer"
    case gcash
    case giropay
    case gopay
    case grabpay
    case idBankTransfer = "id_bank_transfer"
    case ideal
    case interac
    case internationalBankWire = "international_bank_wire"
    case kakaoPay = "kakao_pay"
    case klarna
    case klarnaPayLater = "klarna_pay_later"
    case klarnaPayNow = "klarna_pay_now"
    case konbini
    case krCard = "kr_card"
    case krMarket = "kr_market"
    case kriya
    case kueski
    case link
    case mbWay = "mb_way"
    case mPesa = "m_pesa"
    case mercadoPago = "mercado_pago"
    case mercadoPagoAr = "mercado_pago_ar"
    case mercadoPagoMx = "mercado_pago_mx"
    case mobilepay
    case modo
    case mondu
    case multibanco
    case naverPay = "naver_pay"
    case nequi
    case netbanking
    case ngBank = "ng_bank"
    case ngBankTransfer = "ng_bank_transfer"
    case ngCard = "ng_card"
    case ngMarket = "ng_market"
    case ngUssd = "ng_ussd"
    case ngWallet = "ng_wallet"
    case nupay
    case nzBankAccount = "nz_bank_account"
    case oney
    case oney3X = "oney_3x"
    case oney4X = "oney_4x"
    case opay
    case oxxo
    case p24
    case pagoEfectivo = "pago_efectivo"
    case pse
    case payByBank = "pay_by_bank"
    case payco
    case paynow
    case paypal
    case paypay
    case payto
    case paytoEmail = "payto_email"
    case paytoPhone = "payto_phone"
    case paytoBankAccount = "payto_bank_account"
    case pix
    case pixAutomatico = "pix_automatico"
    case promptpay
    case qris
    case rapipago
    case rechnung
    case revolutPay = "revolut_pay"
    case samsungPay = "samsung_pay"
    case satispay
    case scalapay
    case sencillito
    case sepaDebit = "sepa_debit"
    case sequra
    case servipag
    case sezzle
    case shopPay = "shop_pay"
    case shopeepay
    case sofort
    case southKoreaMarket = "south_korea_market"
    case spei
    case splitit
    case sunbit
    case swish
    case tabby
    case tamara
    case touchNGo = "touch_n_go"
    case twint
    case upi
    case usBankAccount = "us_bank_account"
    case usBankTransfer = "us_bank_transfer"
    case venmo
    case vipps
    case webpay
    case wechatPay = "wechat_pay"
    case wero
    case yape
    case zip
}