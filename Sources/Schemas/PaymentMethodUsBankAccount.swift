import Foundation

public struct PaymentMethodUsBankAccount: Codable, Hashable, Sendable {
    /// The type of bank account, such as `checking` or `savings`. Null when not available.
    public let accountType: Nullable<String>
    /// The name of the bank that holds the account. Null when not available.
    public let bankName: Nullable<String>
    /// The last four digits of the bank account number. Null when not available.
    public let last4: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountType: Nullable<String>,
        bankName: Nullable<String>,
        last4: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountType = accountType
        self.bankName = bankName
        self.last4 = last4
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountType = try container.decode(Nullable<String>.self, forKey: .accountType)
        self.bankName = try container.decode(Nullable<String>.self, forKey: .bankName)
        self.last4 = try container.decode(Nullable<String>.self, forKey: .last4)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountType, forKey: .accountType)
        try container.encode(self.bankName, forKey: .bankName)
        try container.encode(self.last4, forKey: .last4)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountType = "account_type"
        case bankName = "bank_name"
        case last4
    }
}