import Foundation

public struct PaymentMethodSepaDebit: Codable, Hashable, Sendable {
    /// The code of the bank that holds the account. Null when not available.
    public let bankCode: Nullable<String>
    /// The code of the bank branch that holds the account. Null when not available.
    public let branchCode: Nullable<String>
    /// The country of the bank account, as an ISO 3166-1 alpha-2 code. Null when not available.
    public let country: Nullable<String>
    /// The last four digits of the IBAN. Null when not available.
    public let last4: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        bankCode: Nullable<String>,
        branchCode: Nullable<String>,
        country: Nullable<String>,
        last4: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.bankCode = bankCode
        self.branchCode = branchCode
        self.country = country
        self.last4 = last4
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bankCode = try container.decode(Nullable<String>.self, forKey: .bankCode)
        self.branchCode = try container.decode(Nullable<String>.self, forKey: .branchCode)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.last4 = try container.decode(Nullable<String>.self, forKey: .last4)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.bankCode, forKey: .bankCode)
        try container.encode(self.branchCode, forKey: .branchCode)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.last4, forKey: .last4)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case bankCode = "bank_code"
        case branchCode = "branch_code"
        case country
        case last4
    }
}