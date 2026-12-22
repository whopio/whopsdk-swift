import Foundation

public struct PaymentRuleCheckShares: Codable, Hashable, Sendable {
    /// The billing address result for this sample.
    public let avs: PaymentRuleCheckShare
    /// The card security code result for this sample.
    public let cvv: PaymentRuleCheckShare
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        avs: PaymentRuleCheckShare,
        cvv: PaymentRuleCheckShare,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.avs = avs
        self.cvv = cvv
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.avs = try container.decode(PaymentRuleCheckShare.self, forKey: .avs)
        self.cvv = try container.decode(PaymentRuleCheckShare.self, forKey: .cvv)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.avs, forKey: .avs)
        try container.encode(self.cvv, forKey: .cvv)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case avs
        case cvv
    }
}