import Foundation

public struct SuspensionAppealPayment: Codable, Hashable, Sendable {
    /// The business that received this payment.
    public let accountName: String
    /// The paying customer's email address.
    public let customerEmail: String
    /// The paying customer's display name.
    public let customerName: String
    /// The payment ID, prefixed pay_.
    public let id: String
    /// When the customer paid, as an ISO 8601 timestamp.
    public let paidAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountName: String,
        customerEmail: String,
        customerName: String,
        id: String,
        paidAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountName = accountName
        self.customerEmail = customerEmail
        self.customerName = customerName
        self.id = id
        self.paidAt = paidAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountName = try container.decode(String.self, forKey: .accountName)
        self.customerEmail = try container.decode(String.self, forKey: .customerEmail)
        self.customerName = try container.decode(String.self, forKey: .customerName)
        self.id = try container.decode(String.self, forKey: .id)
        self.paidAt = try container.decode(String.self, forKey: .paidAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountName, forKey: .accountName)
        try container.encode(self.customerEmail, forKey: .customerEmail)
        try container.encode(self.customerName, forKey: .customerName)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.paidAt, forKey: .paidAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountName = "account_name"
        case customerEmail = "customer_email"
        case customerName = "customer_name"
        case id
        case paidAt = "paid_at"
    }
}