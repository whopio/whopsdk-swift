import Foundation

public struct LatestMembershipVariantChange: Codable, Hashable, Sendable {
    /// When the change was requested, as an ISO 8601 timestamp.
    public let createdAt: String
    /// The proration payment, prefixed `pay_`.
    public let paymentId: String
    /// `pending` while payment or application is unresolved, `applied` once the variant changes, or `failed` if the charge failed or was canceled. Whop keeps reconciling unresolved payments after 24 hours and refunds any capture after that window. `refund_processing`, `refunded`, and `refund_failed` mean the charge succeeded but the change could not apply.
    public let status: LatestMembershipVariantChangeStatus
    /// The requested variant, prefixed `plan_`.
    public let variantId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        createdAt: String,
        paymentId: String,
        status: LatestMembershipVariantChangeStatus,
        variantId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.createdAt = createdAt
        self.paymentId = paymentId
        self.status = status
        self.variantId = variantId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.paymentId = try container.decode(String.self, forKey: .paymentId)
        self.status = try container.decode(LatestMembershipVariantChangeStatus.self, forKey: .status)
        self.variantId = try container.decode(String.self, forKey: .variantId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.paymentId, forKey: .paymentId)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.variantId, forKey: .variantId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case createdAt = "created_at"
        case paymentId = "payment_id"
        case status
        case variantId = "variant_id"
    }
}