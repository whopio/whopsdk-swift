import Foundation

/// The card's raw fields. Sent to the vault host and tokenized before it reaches Whop; Whop's servers never receive the number.
public struct CreateDirectRequestPaymentMethodCardDetailsType: Codable, Hashable, Sendable {
    /// The card security code.
    public let cvc: String?
    /// The expiry month.
    public let expMonth: Int
    /// The four-digit expiry year.
    public let expYear: Int
    /// The card number, digits only.
    public let number: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cvc: String? = nil,
        expMonth: Int,
        expYear: Int,
        number: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cvc = cvc
        self.expMonth = expMonth
        self.expYear = expYear
        self.number = number
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cvc = try container.decodeIfPresent(String.self, forKey: .cvc)
        self.expMonth = try container.decode(Int.self, forKey: .expMonth)
        self.expYear = try container.decode(Int.self, forKey: .expYear)
        self.number = try container.decode(String.self, forKey: .number)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.cvc, forKey: .cvc)
        try container.encode(self.expMonth, forKey: .expMonth)
        try container.encode(self.expYear, forKey: .expYear)
        try container.encode(self.number, forKey: .number)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cvc
        case expMonth = "exp_month"
        case expYear = "exp_year"
        case number
    }
}