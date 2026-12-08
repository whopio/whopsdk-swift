import Foundation

/// The account's dispute insurance. Not available to all accounts yet. Requires the `payment:dispute` scope on your API key.
public struct UpdatePreferencesRequestDisputeInsurance: Codable, Hashable, Sendable {
    /// Set it to `true` to enroll the account in dispute insurance and accept the dispute insurance fee on each payment. Whop then sends the account's card payments to an insurer for fraud review. Whop also describes the business to the insurer from what it already knows. Set it to `false` to leave.
    public let enrolled: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        enrolled: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.enrolled = enrolled
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.enrolled = try container.decodeIfPresent(Bool.self, forKey: .enrolled)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.enrolled, forKey: .enrolled)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case enrolled
    }
}