import Foundation

public struct Invoice: Codable, Hashable, Sendable {
    /// The account that sent the invoice.
    public let account: AccountSummary
    public let accountId: String
    public let amountDue: Money
    /// Name that overrides the member's name on this invoice. It shows under Bill to on the invoice and its PDF. It does not change the member or their other invoices. Renewal invoices for the same subscription keep it. `null` when no override is set, and without the `member:basic:read` permission.
    public let billToName: Nullable<String>
    public let billingAddress: Nullable<PaymentAddress>
    public let buyerFeeAmount: Money
    public let buyerFeePercentage: Double
    /// True when the customer pays only the initial fee of each item now and is first charged the renewal price at `subscription_starts_at`. Until then the membership is `scheduled` and has no access.
    public let chargeAtSubscriptionStart: Bool
    /// A signed link that opens this invoice in a checkout session so the buyer can pay it. Pass it as `link` to `POST /checkout_sessions`. Present while the invoice is open. `null` in any other status, for an invoice billed to a business buyer, and for an invoice whose membership was canceled. Also `null` unless you have `payment:charge`, or `invoice:create` or `invoice:update` on an invoice with no `payment_method_id`.
    public let checkoutLink: Nullable<String>
    /// True when `POST /invoices/{id}/cancel` with `cancellation_mode` set to `close` can close this invoice. An open invoice qualifies when all its items are one-time, no payment on it is in progress, and it is not closed yet.
    public let closable: Bool
    /// When the invoice was closed, as an ISO 8601 timestamp. A closed invoice gets no past due reminders and no automatic charges. Closing does not change its `status`. The customer can still pay it with its payment link. `null` for an invoice that was never closed.
    public let closedAt: Nullable<String>
    public let createdAt: String
    public let customerName: Nullable<String>
    /// True when `DELETE /invoices/{id}` can delete this invoice. A draft qualifies unless it is scheduled or bills a subscription. A void invoice qualifies unless it collected money or still awaits a bank wire.
    public let deletable: Bool
    /// The invoice's own discount, as written with `discount_amount`, before it is shared across the line items. Each line item's `item_discount_amount` is taken off on top of it. On a renewal invoice, what the subscription's promo code takes off. `0` when there is none.
    public let discountAmount: Money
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
    /// A durable link that downloads this invoice as a PDF. Unlike a checkout link it keeps working after the invoice is paid, so you can share it with the customer for their records. The PDF shows the customer's name, email, and billing address, so anyone with the link can see them. Present once the invoice is issued, to team members who can read the customer's details. `null` while the invoice is a draft or when you cannot read those details. Also `null` on an unauthenticated read with the invoice or quote token.
    public let pdfDownloadUrl: Nullable<String>
    /// The quote this draft was emailed as: when it was sent and signed, its deposit, and the invoices that bill it. `null` until the draft is first sent with `send_as` set to `quote`. That send also sets the deposit, so an invoice without a quote has no deposit.
    public let quote: Nullable<InvoiceQuote>
    public let recipientEmails: [String]
    /// Whether past due reminders are on for this invoice. Whop sends them to the customer from the day after the due date up to 60 days after it. `true` by default. `false` stops them, including ones already scheduled. Reminders go out only while this and the account's `invoice_reminder_emails` preference are both `true`. A closed invoice gets no reminders. The invoice itself is still sent.
    public let remindersEnabled: Bool
    /// When the invoice's saved payment method will be charged, as an ISO 8601 timestamp. It is the `charge_at` the invoice was sent or issued with. Without one, it is `due_at` when an invoice with a `payment_method_id` is sent or issued before it is due. On a draft, it is the `charge_at` of its scheduled send. `null` otherwise, once the charge starts, and once the invoice is paid, void, or uncollectible.
    public let scheduledChargeAt: Nullable<String>
    /// The `collection_method` a draft's scheduled send applies when it fires. `null` when the draft has no scheduled send or it was scheduled without one, and once the invoice is issued.
    public let scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>
    public let scheduledSendAt: Nullable<String>
    /// Why a scheduled draft could not be sent. Null without invoice read permission, before failure, after issuance, or after scheduling it again.
    public let scheduledSendError: Nullable<InvoiceScheduledSendError>
    /// Whether this draft is issued automatically when its `due_at` arrives. Issuing it charges its `payment_method_id`, or emails its payment link to its `recipient_emails`. `false` for an invoice that is not a draft, for a draft with a scheduled send, and for a draft sent as a quote. `false` while sending the draft would fail for missing recipients or an unavailable payment link. `false` after a scheduled send fails, until you send the draft or schedule it again. `false` for a draft that had no future `due_at` when it was last saved. `false` for a draft created before 2026-11-12T22:00:00Z.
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
        billToName: Nullable<String>,
        billingAddress: Nullable<PaymentAddress>,
        buyerFeeAmount: Money,
        buyerFeePercentage: Double,
        chargeAtSubscriptionStart: Bool,
        checkoutLink: Nullable<String>,
        closable: Bool,
        closedAt: Nullable<String>,
        createdAt: String,
        customerName: Nullable<String>,
        deletable: Bool,
        discountAmount: Money,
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
        pdfDownloadUrl: Nullable<String>,
        quote: Nullable<InvoiceQuote>,
        recipientEmails: [String],
        remindersEnabled: Bool,
        scheduledChargeAt: Nullable<String>,
        scheduledCollectionMethod: Nullable<InvoiceScheduledCollectionMethod>,
        scheduledSendAt: Nullable<String>,
        scheduledSendError: Nullable<InvoiceScheduledSendError>,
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
        self.billToName = billToName
        self.billingAddress = billingAddress
        self.buyerFeeAmount = buyerFeeAmount
        self.buyerFeePercentage = buyerFeePercentage
        self.chargeAtSubscriptionStart = chargeAtSubscriptionStart
        self.checkoutLink = checkoutLink
        self.closable = closable
        self.closedAt = closedAt
        self.createdAt = createdAt
        self.customerName = customerName
        self.deletable = deletable
        self.discountAmount = discountAmount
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
        self.pdfDownloadUrl = pdfDownloadUrl
        self.quote = quote
        self.recipientEmails = recipientEmails
        self.remindersEnabled = remindersEnabled
        self.scheduledChargeAt = scheduledChargeAt
        self.scheduledCollectionMethod = scheduledCollectionMethod
        self.scheduledSendAt = scheduledSendAt
        self.scheduledSendError = scheduledSendError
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
        self.billToName = try container.decode(Nullable<String>.self, forKey: .billToName)
        self.billingAddress = try container.decode(Nullable<PaymentAddress>.self, forKey: .billingAddress)
        self.buyerFeeAmount = try container.decode(Money.self, forKey: .buyerFeeAmount)
        self.buyerFeePercentage = try container.decode(Double.self, forKey: .buyerFeePercentage)
        self.chargeAtSubscriptionStart = try container.decode(Bool.self, forKey: .chargeAtSubscriptionStart)
        self.checkoutLink = try container.decode(Nullable<String>.self, forKey: .checkoutLink)
        self.closable = try container.decode(Bool.self, forKey: .closable)
        self.closedAt = try container.decode(Nullable<String>.self, forKey: .closedAt)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.customerName = try container.decode(Nullable<String>.self, forKey: .customerName)
        self.deletable = try container.decode(Bool.self, forKey: .deletable)
        self.discountAmount = try container.decode(Money.self, forKey: .discountAmount)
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
        self.pdfDownloadUrl = try container.decode(Nullable<String>.self, forKey: .pdfDownloadUrl)
        self.quote = try container.decode(Nullable<InvoiceQuote>.self, forKey: .quote)
        self.recipientEmails = try container.decode([String].self, forKey: .recipientEmails)
        self.remindersEnabled = try container.decode(Bool.self, forKey: .remindersEnabled)
        self.scheduledChargeAt = try container.decode(Nullable<String>.self, forKey: .scheduledChargeAt)
        self.scheduledCollectionMethod = try container.decode(Nullable<InvoiceScheduledCollectionMethod>.self, forKey: .scheduledCollectionMethod)
        self.scheduledSendAt = try container.decode(Nullable<String>.self, forKey: .scheduledSendAt)
        self.scheduledSendError = try container.decode(Nullable<InvoiceScheduledSendError>.self, forKey: .scheduledSendError)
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
        try container.encode(self.billToName, forKey: .billToName)
        try container.encode(self.billingAddress, forKey: .billingAddress)
        try container.encode(self.buyerFeeAmount, forKey: .buyerFeeAmount)
        try container.encode(self.buyerFeePercentage, forKey: .buyerFeePercentage)
        try container.encode(self.chargeAtSubscriptionStart, forKey: .chargeAtSubscriptionStart)
        try container.encode(self.checkoutLink, forKey: .checkoutLink)
        try container.encode(self.closable, forKey: .closable)
        try container.encode(self.closedAt, forKey: .closedAt)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.customerName, forKey: .customerName)
        try container.encode(self.deletable, forKey: .deletable)
        try container.encode(self.discountAmount, forKey: .discountAmount)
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
        try container.encode(self.pdfDownloadUrl, forKey: .pdfDownloadUrl)
        try container.encode(self.quote, forKey: .quote)
        try container.encode(self.recipientEmails, forKey: .recipientEmails)
        try container.encode(self.remindersEnabled, forKey: .remindersEnabled)
        try container.encode(self.scheduledChargeAt, forKey: .scheduledChargeAt)
        try container.encode(self.scheduledCollectionMethod, forKey: .scheduledCollectionMethod)
        try container.encode(self.scheduledSendAt, forKey: .scheduledSendAt)
        try container.encode(self.scheduledSendError, forKey: .scheduledSendError)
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
        case billToName = "bill_to_name"
        case billingAddress = "billing_address"
        case buyerFeeAmount = "buyer_fee_amount"
        case buyerFeePercentage = "buyer_fee_percentage"
        case chargeAtSubscriptionStart = "charge_at_subscription_start"
        case checkoutLink = "checkout_link"
        case closable
        case closedAt = "closed_at"
        case createdAt = "created_at"
        case customerName = "customer_name"
        case deletable
        case discountAmount = "discount_amount"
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
        case pdfDownloadUrl = "pdf_download_url"
        case quote
        case recipientEmails = "recipient_emails"
        case remindersEnabled = "reminders_enabled"
        case scheduledChargeAt = "scheduled_charge_at"
        case scheduledCollectionMethod = "scheduled_collection_method"
        case scheduledSendAt = "scheduled_send_at"
        case scheduledSendError = "scheduled_send_error"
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