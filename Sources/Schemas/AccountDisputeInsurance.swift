import Foundation

public struct AccountDisputeInsurance: Codable, Hashable, Sendable {
    /// Whether the account is enrolled in dispute insurance. While it is, Whop sends the account's card payments to an insurer for fraud review.
    public let enrolled: Bool
    /// Whether fraud disputes on the account's payments are covered yet. `calibrating`: the insurer is learning the account's payments after it enrolled, so no fraud dispute is covered yet. `active`: a fraud dispute is covered when the insurer approved its payment. Whop moves the account from `calibrating` to `active`. `null` when the account is not enrolled.
    public let status: Nullable<AccountDisputeInsuranceStatus>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enrolled: Bool,
        status: Nullable<AccountDisputeInsuranceStatus>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enrolled = enrolled
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enrolled = try container.decode(Bool.self, forKey: .enrolled)
        self.status = try container.decode(Nullable<AccountDisputeInsuranceStatus>.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.enrolled, forKey: .enrolled)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enrolled
        case status
    }
}