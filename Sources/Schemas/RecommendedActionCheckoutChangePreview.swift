import Foundation

public struct RecommendedActionCheckoutChangePreview: Codable, Hashable, Sendable {
    /// The checkout as it stands.
    public let control: RecommendedActionCheckoutPreviewSide
    /// Plan the two checkouts are previewed on, prefixed `plan_`.
    public let planId: String
    /// The checkout with the change.
    public let treatment: RecommendedActionCheckoutPreviewSide
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        control: RecommendedActionCheckoutPreviewSide,
        planId: String,
        treatment: RecommendedActionCheckoutPreviewSide,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.control = control
        self.planId = planId
        self.treatment = treatment
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.control = try container.decode(RecommendedActionCheckoutPreviewSide.self, forKey: .control)
        self.planId = try container.decode(String.self, forKey: .planId)
        self.treatment = try container.decode(RecommendedActionCheckoutPreviewSide.self, forKey: .treatment)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.control, forKey: .control)
        try container.encode(self.planId, forKey: .planId)
        try container.encode(self.treatment, forKey: .treatment)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case control
        case planId = "plan_id"
        case treatment
    }
}