import Foundation

public struct AccountTaxValidation: Codable, Hashable, Sendable {
    public let reason: Nullable<AccountTaxValidationReason>
    public let status: AccountTaxValidationStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        reason: Nullable<AccountTaxValidationReason>,
        status: AccountTaxValidationStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.reason = reason
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.reason = try container.decode(Nullable<AccountTaxValidationReason>.self, forKey: .reason)
        self.status = try container.decode(AccountTaxValidationStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.reason, forKey: .reason)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case reason
        case status
    }
}