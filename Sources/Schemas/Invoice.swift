import Foundation

public struct Invoice: Codable, Hashable, Sendable {
    /// The account that sent the invoice.
    public let account: AccountSummary
    public let accountId: String
    public let amountDue: Money
    public let billingAddress: Nullable<PaymentAddress>
    public let buyerFeeAmount: Money
    public let buyerFeePercentage: Double
    /// True when the customer pays only the initial fee of each item now and is first charged the renewal price at `subscription_starts_at`. Until then the membership is `scheduled` and has no access.
    public let chargeAtSubscriptionStart: Bool
    /// A signed link that opens this invoice in a checkout session so the buyer can pay it. Pass it as `link` to `POST /checkout_sessions`. Present while the invoice is open. `null` in any other status, for an invoice billed to a business buyer, and for an invoice whose membership was canceled. Also `null` unless you have `payment:charge`, or `invoice:create` or `invoice:update` on an invoice with no `payment_method_id`.
    public let checkoutLink: Nullable<String>
    public let createdAt: String
    public let customerName: Nullable<String>
    /// True when `DELETE /invoices/{id}` can delete this invoice. A draft qualifies unless it is scheduled or bills a subscription. A void invoice qualifies unless it collected money or still awaits a bank wire.
    public let deletable: Bool
    public let dueAt: Nullable<String>
    public let emailAddress: Nullable<String>
    public let id: String
    public let invoicePrefix: Nullable<String>
    /// When the invoice was issued, as an ISO 8601 timestamp. This is when it left draft, which can be after `created_at` for an invoice drafted or scheduled ahead. `null` while the invoice is a draft, and for invoices issued before this field was introduced.
    public let issuedAt: Nullable<String>
    public let lineItems: [InvoiceLineItem]
    public let mailingAddressId: Nullable<String>
    public let memberId: Nullable<String>
    /// The membership this invoice bills, prefixed `mem_`. For a renewal invoice, it is the subscription that renews. For an invoice with a recurring item, it is the membership created when the invoice is issued. Null for one-off invoices, for a draft not yet issued, and without the member:basic:read permission.
    public let membershipId: Nullable<String>
    /// A note to the customer, shown on the invoice email, PDF, and checkout page with its line breaks kept. `null` when none is set.
    public let memo: Nullable<String>
    /// Key-value pairs the seller stored on the invoice. Empty when the invoice is read without a credential.
    public let metadata: [String: String]
    public let number: String
    public let object: InvoiceObject
    public let overdue: Bool
    public let paidAt: Nullable<String>
    /// The payment methods the customer can choose from when paying through the invoice's checkout link. It takes precedence over the invoice's variants and the account. `null` when the invoice uses its variants' payment methods.
    public let paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>
    public let paymentMethodId: Nullable<String>
    /// When the customer accepted and signed the quote, as an ISO 8601 timestamp. An edit to the draft clears it, unless the edit changes only `recipient_emails`. `null` when the quote was not accepted.
    public let quoteAcceptedAt: Nullable<String>
    /// How much of the quote its paid invoices in `quote_invoice_ids` cover, before tax. `null` when the invoice was never sent as a quote.
    public let quoteAmountPaid: Nullable<Money>
    /// How much of the quote is not yet billed: its line items before tax, minus every invoice in `quote_invoice_ids`. `null` when the invoice was never sent as a quote.
    public let quoteAmountRemaining: Nullable<Money>
    /// How much is billed as a deposit when the customer signs, before tax. `null` when the quote has no deposit.
    public let quoteDepositAmount: Nullable<Money>
    /// The share of the quote billed as a deposit when the customer signs, such as `30` for 30%. `null` when the deposit is a fixed amount or there is none.
    public let quoteDepositPercentage: Nullable<Double>
    public let quoteInvoiceIds: [String]
    /// Where the customer pays the next unpaid invoice in `quote_invoice_ids`. Only returned when the quote is read with its customer `token`. `null` otherwise, and when nothing is waiting to be paid.
    public let quotePaymentUrl: Nullable<String>
    /// When the draft was last emailed to its recipients as a quote, as an ISO 8601 timestamp. A quote stays a draft and cannot be paid. It is not issued on its `due_at`. `null` when the invoice was never sent as a quote.
    public let quoteSentAt: Nullable<String>
    /// A link to the signature the customer drew, as a PNG image with a transparent background. The link expires after a short time. `null` when the quote was not accepted, and for a credential without the member:basic:read permission.
    public let quoteSignatureUrl: Nullable<String>
    /// The email address of the Whop user who signed the quote. `null` when the quote was not accepted, when the signer was not signed in to Whop, and without the member:email:read permission.
    public let quoteSignerEmail: Nullable<String>
    /// The full name the customer typed to sign the quote. `null` when the quote was not accepted, and for a credential without the member:basic:read permission.
    public let quoteSignerName: Nullable<String>
    public let recipientEmails: [String]
    /// When the invoice's saved payment method will be charged, as an ISO 8601 timestamp. It is the `charge_at` the invoice was sent or issued with. Without one, it is `due_at` when an invoice with a `payment_method_id` is sent or issued before it is due. On a draft, it is the `charge_at` of its scheduled send. `null` otherwise, once the charge starts, and once the invoice is paid, void, or uncollectible.
    public let scheduledChargeAt: Nullable<String>
    /// The `collection_method` a draft's scheduled send applies when it fires. `null` when the draft has no scheduled send or it was scheduled without one, and once the invoice is issued.
    public let scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>
    public let scheduledSendAt: Nullable<String>
    /// Whether this draft is issued automatically when its `due_at` arrives. Issuing it charges its `payment_method_id`, or emails its payment link to its `recipient_emails`. `false` for an invoice that is not a draft, for a draft with a scheduled send, and for a draft sent as a quote. `false` while sending the draft would fail for missing recipients or an unavailable payment link. `false` for a draft that had no future `due_at` when it was last saved. `false` for a draft created before 2026-11-12T22:00:00Z.
    public let sendsOnDueDate: Bool
    public let status: InvoiceStatus
    /// When the first billing period of the invoice's recurring items starts, as an ISO 8601 timestamp. Renewals count from this moment. `null` starts the period when the invoice is paid, and so does a time that has passed by then. An invoice with a start date skips its variants' free trial. With `charge_at_subscription_start`, the subscription and its access begin at this moment instead.
    public let subscriptionStartsAt: Nullable<String>
    public let subtotal: Money
    /// The tax charged on the invoice. On a draft, it is an estimate once the draft has a complete billing address, calculated as if it were issued now. Issuing calculates it again, so the final tax can differ. `null` on a draft without a complete billing address, and when tax could not be estimated.
    public let taxAmount: Nullable<Money>
    /// The IANA time zone for the dates on the invoice's email and PDF, such as `America/New_York`. `UTC` unless one was set.
    public let timeZone: String
    /// The amount the invoice charges, including tax. On a draft, it includes the estimated `tax_amount`, if any.
    public let total: Money
    public let totalsStatus: InvoiceTotalsStatus
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: AccountSummary,
        accountId: String,
        amountDue: Money,
        billingAddress: Nullable<PaymentAddress>,
        buyerFeeAmount: Money,
        buyerFeePercentage: Double,
        chargeAtSubscriptionStart: Bool,
        checkoutLink: Nullable<String>,
        createdAt: String,
        customerName: Nullable<String>,
        deletable: Bool,
        dueAt: Nullable<String>,
        emailAddress: Nullable<String>,
        id: String,
        invoicePrefix: Nullable<String>,
        issuedAt: Nullable<String>,
        lineItems: [InvoiceLineItem],
        mailingAddressId: Nullable<String>,
        memberId: Nullable<String>,
        membershipId: Nullable<String>,
        memo: Nullable<String>,
        metadata: [String: String],
        number: String,
        object: InvoiceObject,
        overdue: Bool,
        paidAt: Nullable<String>,
        paymentMethodConfiguration: Nullable<CheckoutSessionPaymentMethodConfiguration>,
        paymentMethodId: Nullable<String>,
        quoteAcceptedAt: Nullable<String>,
        quoteAmountPaid: Nullable<Money>,
        quoteAmountRemaining: Nullable<Money>,
        quoteDepositAmount: Nullable<Money>,
        quoteDepositPercentage: Nullable<Double>,
        quoteInvoiceIds: [String],
        quotePaymentUrl: Nullable<String>,
        quoteSentAt: Nullable<String>,
        quoteSignatureUrl: Nullable<String>,
        quoteSignerEmail: Nullable<String>,
        quoteSignerName: Nullable<String>,
        recipientEmails: [String],
        scheduledChargeAt: Nullable<String>,
        scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>,
        scheduledSendAt: Nullable<String>,
        sendsOnDueDate: Bool,
        status: InvoiceStatus,
        subscriptionStartsAt: Nullable<String>,
        subtotal: Money,
        taxAmount: Nullable<Money>,
        timeZone: String,
        total: Money,
        totalsStatus: InvoiceTotalsStatus,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.accountId = accountId
        self.amountDue = amountDue
        self.billingAddress = billingAddress
        self.buyerFeeAmount = buyerFeeAmount
        self.buyerFeePercentage = buyerFeePercentage
        self.chargeAtSubscriptionStart = chargeAtSubscriptionStart
        self.checkoutLink = checkoutLink
        self.createdAt = createdAt
        self.customerName = customerName
        self.deletable = deletable
        self.dueAt = dueAt
        self.emailAddress = emailAddress
        self.id = id
        self.invoicePrefix = invoicePrefix
        self.issuedAt = issuedAt
        self.lineItems = lineItems
        self.mailingAddressId = mailingAddressId
        self.memberId = memberId
        self.membershipId = membershipId
        self.memo = memo
        self.metadata = metadata
        self.number = number
        self.object = object
        self.overdue = overdue
        self.paidAt = paidAt
        self.paymentMethodConfiguration = paymentMethodConfiguration
        self.paymentMethodId = paymentMethodId
        self.quoteAcceptedAt = quoteAcceptedAt
        self.quoteAmountPaid = quoteAmountPaid
        self.quoteAmountRemaining = quoteAmountRemaining
        self.quoteDepositAmount = quoteDepositAmount
        self.quoteDepositPercentage = quoteDepositPercentage
        self.quoteInvoiceIds = quoteInvoiceIds
        self.quotePaymentUrl = quotePaymentUrl
        self.quoteSentAt = quoteSentAt
        self.quoteSignatureUrl = quoteSignatureUrl
        self.quoteSignerEmail = quoteSignerEmail
        self.quoteSignerName = quoteSignerName
        self.recipientEmails = recipientEmails
        self.scheduledChargeAt = scheduledChargeAt
        self.scheduledCollectionMethod = scheduledCollectionMethod
        self.scheduledSendAt = scheduledSendAt
        self.sendsOnDueDate = sendsOnDueDate
        self.status = status
        self.subscriptionStartsAt = subscriptionStartsAt
        self.subtotal = subtotal
        self.taxAmount = taxAmount
        self.timeZone = timeZone
        self.total = total
        self.totalsStatus = totalsStatus
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(AccountSummary.self, forKey: .account)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.amountDue = try container.decode(Money.self, forKey: .amountDue)
        self.billingAddress = try container.decode(Nullable<PaymentAddress>.self, forKey: .billingAddress)
        self.buyerFeeAmount = try container.decode(Money.self, forKey: .buyerFeeAmount)
        self.buyerFeePercentage = try container.decode(Double.self, forKey: .buyerFeePercentage)
        self.chargeAtSubscriptionStart = try container.decode(Bool.self, forKey: .chargeAtSubscriptionStart)
        self.checkoutLink = try container.decode(Nullable<String>.self, forKey: .checkoutLink)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.customerName = try container.decode(Nullable<String>.self, forKey: .customerName)
        self.deletable = try container.decode(Bool.self, forKey: .deletable)
        self.dueAt = try container.decode(Nullable<String>.self, forKey: .dueAt)
        self.emailAddress = try container.decode(Nullable<String>.self, forKey: .emailAddress)
        self.id = try container.decode(String.self, forKey: .id)
        self.invoicePrefix = try container.decode(Nullable<String>.self, forKey: .invoicePrefix)
        self.issuedAt = try container.decode(Nullable<String>.self, forKey: .issuedAt)
        self.lineItems = try container.decode([InvoiceLineItem].self, forKey: .lineItems)
        self.mailingAddressId = try container.decode(Nullable<String>.self, forKey: .mailingAddressId)
        self.memberId = try container.decode(Nullable<String>.self, forKey: .memberId)
        self.membershipId = try container.decode(Nullable<String>.self, forKey: .membershipId)
        self.memo = try container.decode(Nullable<String>.self, forKey: .memo)
        self.metadata = try container.decode([String: String].self, forKey: .metadata)
        self.number = try container.decode(String.self, forKey: .number)
        self.object = try container.decode(InvoiceObject.self, forKey: .object)
        self.overdue = try container.decode(Bool.self, forKey: .overdue)
        self.paidAt = try container.decode(Nullable<String>.self, forKey: .paidAt)
        self.paymentMethodConfiguration = try container.decode(Nullable<CheckoutSessionPaymentMethodConfiguration>.self, forKey: .paymentMethodConfiguration)
        self.paymentMethodId = try container.decode(Nullable<String>.self, forKey: .paymentMethodId)
        self.quoteAcceptedAt = try container.decode(Nullable<String>.self, forKey: .quoteAcceptedAt)
        self.quoteAmountPaid = try container.decode(Nullable<Money>.self, forKey: .quoteAmountPaid)
        self.quoteAmountRemaining = try container.decode(Nullable<Money>.self, forKey: .quoteAmountRemaining)
        self.quoteDepositAmount = try container.decode(Nullable<Money>.self, forKey: .quoteDepositAmount)
        self.quoteDepositPercentage = try container.decode(Nullable<Double>.self, forKey: .quoteDepositPercentage)
        self.quoteInvoiceIds = try container.decode([String].self, forKey: .quoteInvoiceIds)
        self.quotePaymentUrl = try container.decode(Nullable<String>.self, forKey: .quotePaymentUrl)
        self.quoteSentAt = try container.decode(Nullable<String>.self, forKey: .quoteSentAt)
        self.quoteSignatureUrl = try container.decode(Nullable<String>.self, forKey: .quoteSignatureUrl)
        self.quoteSignerEmail = try container.decode(Nullable<String>.self, forKey: .quoteSignerEmail)
        self.quoteSignerName = try container.decode(Nullable<String>.self, forKey: .quoteSignerName)
        self.recipientEmails = try container.decode([String].self, forKey: .recipientEmails)
        self.scheduledChargeAt = try container.decode(Nullable<String>.self, forKey: .scheduledChargeAt)
        self.scheduledCollectionMethod = try container.decode(Nullable<InvoiceScheduledCollectionMethod>.self, forKey: .scheduledCollectionMethod)
        self.scheduledSendAt = try container.decode(Nullable<String>.self, forKey: .scheduledSendAt)
        self.sendsOnDueDate = try container.decode(Bool.self, forKey: .sendsOnDueDate)
        self.status = try container.decode(InvoiceStatus.self, forKey: .status)
        self.subscriptionStartsAt = try container.decode(Nullable<String>.self, forKey: .subscriptionStartsAt)
        self.subtotal = try container.decode(Money.self, forKey: .subtotal)
        self.taxAmount = try container.decode(Nullable<Money>.self, forKey: .taxAmount)
        self.timeZone = try container.decode(String.self, forKey: .timeZone)
        self.total = try container.decode(Money.self, forKey: .total)
        self.totalsStatus = try container.decode(InvoiceTotalsStatus.self, forKey: .totalsStatus)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.account, forKey: .account)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.amountDue, forKey: .amountDue)
        try container.encode(self.billingAddress, forKey: .billingAddress)
        try container.encode(self.buyerFeeAmount, forKey: .buyerFeeAmount)
        try container.encode(self.buyerFeePercentage, forKey: .buyerFeePercentage)
        try container.encode(self.chargeAtSubscriptionStart, forKey: .chargeAtSubscriptionStart)
        try container.encode(self.checkoutLink, forKey: .checkoutLink)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.customerName, forKey: .customerName)
        try container.encode(self.deletable, forKey: .deletable)
        try container.encode(self.dueAt, forKey: .dueAt)
        try container.encode(self.emailAddress, forKey: .emailAddress)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.invoicePrefix, forKey: .invoicePrefix)
        try container.encode(self.issuedAt, forKey: .issuedAt)
        try container.encode(self.lineItems, forKey: .lineItems)
        try container.encode(self.mailingAddressId, forKey: .mailingAddressId)
        try container.encode(self.memberId, forKey: .memberId)
        try container.encode(self.membershipId, forKey: .membershipId)
        try container.encode(self.memo, forKey: .memo)
        try container.encode(self.metadata, forKey: .metadata)
        try container.encode(self.number, forKey: .number)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.overdue, forKey: .overdue)
        try container.encode(self.paidAt, forKey: .paidAt)
        try container.encode(self.paymentMethodConfiguration, forKey: .paymentMethodConfiguration)
        try container.encode(self.paymentMethodId, forKey: .paymentMethodId)
        try container.encode(self.quoteAcceptedAt, forKey: .quoteAcceptedAt)
        try container.encode(self.quoteAmountPaid, forKey: .quoteAmountPaid)
        try container.encode(self.quoteAmountRemaining, forKey: .quoteAmountRemaining)
        try container.encode(self.quoteDepositAmount, forKey: .quoteDepositAmount)
        try container.encode(self.quoteDepositPercentage, forKey: .quoteDepositPercentage)
        try container.encode(self.quoteInvoiceIds, forKey: .quoteInvoiceIds)
        try container.encode(self.quotePaymentUrl, forKey: .quotePaymentUrl)
        try container.encode(self.quoteSentAt, forKey: .quoteSentAt)
        try container.encode(self.quoteSignatureUrl, forKey: .quoteSignatureUrl)
        try container.encode(self.quoteSignerEmail, forKey: .quoteSignerEmail)
        try container.encode(self.quoteSignerName, forKey: .quoteSignerName)
        try container.encode(self.recipientEmails, forKey: .recipientEmails)
        try container.encode(self.scheduledChargeAt, forKey: .scheduledChargeAt)
        try container.encode(self.scheduledCollectionMethod, forKey: .scheduledCollectionMethod)
        try container.encode(self.scheduledSendAt, forKey: .scheduledSendAt)
        try container.encode(self.sendsOnDueDate, forKey: .sendsOnDueDate)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.subscriptionStartsAt, forKey: .subscriptionStartsAt)
        try container.encode(self.subtotal, forKey: .subtotal)
        try container.encode(self.taxAmount, forKey: .taxAmount)
        try container.encode(self.timeZone, forKey: .timeZone)
        try container.encode(self.total, forKey: .total)
        try container.encode(self.totalsStatus, forKey: .totalsStatus)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case accountId = "account_id"
        case amountDue = "amount_due"
        case billingAddress = "billing_address"
        case buyerFeeAmount = "buyer_fee_amount"
        case buyerFeePercentage = "buyer_fee_percentage"
        case chargeAtSubscriptionStart = "charge_at_subscription_start"
        case checkoutLink = "checkout_link"
        case createdAt = "created_at"
        case customerName = "customer_name"
        case deletable
        case dueAt = "due_at"
        case emailAddress = "email_address"
        case id
        case invoicePrefix = "invoice_prefix"
        case issuedAt = "issued_at"
        case lineItems = "line_items"
        case mailingAddressId = "mailing_address_id"
        case memberId = "member_id"
        case membershipId = "membership_id"
        case memo
        case metadata
        case number
        case object
        case overdue
        case paidAt = "paid_at"
        case paymentMethodConfiguration = "payment_method_configuration"
        case paymentMethodId = "payment_method_id"
        case quoteAcceptedAt = "quote_accepted_at"
        case quoteAmountPaid = "quote_amount_paid"
        case quoteAmountRemaining = "quote_amount_remaining"
        case quoteDepositAmount = "quote_deposit_amount"
        case quoteDepositPercentage = "quote_deposit_percentage"
        case quoteInvoiceIds = "quote_invoice_ids"
        case quotePaymentUrl = "quote_payment_url"
        case quoteSentAt = "quote_sent_at"
        case quoteSignatureUrl = "quote_signature_url"
        case quoteSignerEmail = "quote_signer_email"
        case quoteSignerName = "quote_signer_name"
        case recipientEmails = "recipient_emails"
        case scheduledChargeAt = "scheduled_charge_at"
        case scheduledCollectionMethod = "scheduled_collection_method"
        case scheduledSendAt = "scheduled_send_at"
        case sendsOnDueDate = "sends_on_due_date"
        case status
        case subscriptionStartsAt = "subscription_starts_at"
        case subtotal
        case taxAmount = "tax_amount"
        case timeZone = "time_zone"
        case total
        case totalsStatus = "totals_status"
        case updatedAt = "updated_at"
    }
}