import Foundation

public struct InvoiceQuote: Codable, Hashable, Sendable {
    /// When the customer accepted and signed the quote, as an ISO 8601 timestamp. An edit to the draft clears it, unless the edit changes only `recipient_emails`. `null` when the quote was not accepted.
    public let acceptedAt: Nullable<String>
    /// How much of the quote its paid invoices in `invoice_ids` cover, before tax.
    public let amountPaid: Money
    /// How much of the quote is not yet billed: its line items before tax, minus every invoice in `invoice_ids`.
    public let amountRemaining: Money
    /// How much is billed as a deposit when the customer signs, before tax. `null` when the quote has no deposit.
    public let depositAmount: Nullable<Money>
    /// The share of the quote billed as a deposit when the customer signs, such as `30` for 30%. `null` when the deposit is a fixed amount or there is none.
    public let depositPercentage: Nullable<Double>
    public let invoiceIds: [String]
    /// Where the customer pays the next unpaid invoice in `invoice_ids`. Only returned when the quote is read with its customer `token`. `null` otherwise, and when nothing is waiting to be paid.
    public let paymentUrl: Nullable<String>
    /// When the draft was last emailed to its recipients as a quote, as an ISO 8601 timestamp. A quote stays a draft and cannot be paid. It is not issued on its `due_at`.
    public let sentAt: String
    /// A link to the signature the customer drew, as a PNG image with a transparent background. The link expires after a short time. `null` when the quote was not accepted, and for a credential without the member:basic:read permission.
    public let signatureUrl: Nullable<String>
    /// The email address of the Whop user who signed the quote. `null` when the quote was not accepted, when the signer was not signed in to Whop, and without the member:email:read permission.
    public let signerEmail: Nullable<String>
    /// The full name the customer typed to sign the quote. `null` when the quote was not accepted, and for a credential without the member:basic:read permission.
    public let signerName: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        acceptedAt: Nullable<String>,
        amountPaid: Money,
        amountRemaining: Money,
        depositAmount: Nullable<Money>,
        depositPercentage: Nullable<Double>,
        invoiceIds: [String],
        paymentUrl: Nullable<String>,
        sentAt: String,
        signatureUrl: Nullable<String>,
        signerEmail: Nullable<String>,
        signerName: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.acceptedAt = acceptedAt
        self.amountPaid = amountPaid
        self.amountRemaining = amountRemaining
        self.depositAmount = depositAmount
        self.depositPercentage = depositPercentage
        self.invoiceIds = invoiceIds
        self.paymentUrl = paymentUrl
        self.sentAt = sentAt
        self.signatureUrl = signatureUrl
        self.signerEmail = signerEmail
        self.signerName = signerName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.acceptedAt = try container.decode(Nullable<String>.self, forKey: .acceptedAt)
        self.amountPaid = try container.decode(Money.self, forKey: .amountPaid)
        self.amountRemaining = try container.decode(Money.self, forKey: .amountRemaining)
        self.depositAmount = try container.decode(Nullable<Money>.self, forKey: .depositAmount)
        self.depositPercentage = try container.decode(Nullable<Double>.self, forKey: .depositPercentage)
        self.invoiceIds = try container.decode([String].self, forKey: .invoiceIds)
        self.paymentUrl = try container.decode(Nullable<String>.self, forKey: .paymentUrl)
        self.sentAt = try container.decode(String.self, forKey: .sentAt)
        self.signatureUrl = try container.decode(Nullable<String>.self, forKey: .signatureUrl)
        self.signerEmail = try container.decode(Nullable<String>.self, forKey: .signerEmail)
        self.signerName = try container.decode(Nullable<String>.self, forKey: .signerName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.acceptedAt, forKey: .acceptedAt)
        try container.encode(self.amountPaid, forKey: .amountPaid)
        try container.encode(self.amountRemaining, forKey: .amountRemaining)
        try container.encode(self.depositAmount, forKey: .depositAmount)
        try container.encode(self.depositPercentage, forKey: .depositPercentage)
        try container.encode(self.invoiceIds, forKey: .invoiceIds)
        try container.encode(self.paymentUrl, forKey: .paymentUrl)
        try container.encode(self.sentAt, forKey: .sentAt)
        try container.encode(self.signatureUrl, forKey: .signatureUrl)
        try container.encode(self.signerEmail, forKey: .signerEmail)
        try container.encode(self.signerName, forKey: .signerName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case acceptedAt = "accepted_at"
        case amountPaid = "amount_paid"
        case amountRemaining = "amount_remaining"
        case depositAmount = "deposit_amount"
        case depositPercentage = "deposit_percentage"
        case invoiceIds = "invoice_ids"
        case paymentUrl = "payment_url"
        case sentAt = "sent_at"
        case signatureUrl = "signature_url"
        case signerEmail = "signer_email"
        case signerName = "signer_name"
    }
}