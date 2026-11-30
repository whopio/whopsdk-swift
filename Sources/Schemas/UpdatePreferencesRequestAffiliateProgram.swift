import Foundation

/// The account's affiliate program. Only the fields you send change, and fields left out keep their current values. To clear a field, set it to `null`. To turn affiliates on or off, set `global_affiliate_status` and `member_affiliate_status` on each product with `PATCH /products/{id}`. Requires the `affiliate:update` scope on your API key.
public struct UpdatePreferencesRequestAffiliateProgram: Codable, Hashable, Sendable {
    /// The questions the affiliate application asks, in order. A question with an `id` is updated, a question without one is added, and questions left out are removed. Up to 20 questions. Pass an empty array or `null` to remove every question.
    public let applicationQuestions: Nullable<[UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItem]>?
    /// Whether a person must apply and get approval to become an affiliate.
    public let applicationRequired: Bool?
    /// The product to feature for affiliates, prefixed `prod_`. It must belong to the account and allow global affiliates. Pass `null` to clear it.
    public let featuredProductId: Nullable<String>?
    /// The instructions for the account's affiliates. Pass `null` or an empty string to clear them.
    public let instructions: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        applicationQuestions: Nullable<[UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItem]>? = nil,
        applicationRequired: Bool? = nil,
        featuredProductId: Nullable<String>? = nil,
        instructions: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.applicationQuestions = applicationQuestions
        self.applicationRequired = applicationRequired
        self.featuredProductId = featuredProductId
        self.instructions = instructions
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.applicationQuestions = try container.decodeNullableIfPresent([UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItem].self, forKey: .applicationQuestions)
        self.applicationRequired = try container.decodeIfPresent(Bool.self, forKey: .applicationRequired)
        self.featuredProductId = try container.decodeNullableIfPresent(String.self, forKey: .featuredProductId)
        self.instructions = try container.decodeNullableIfPresent(String.self, forKey: .instructions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.applicationQuestions, forKey: .applicationQuestions)
        try container.encodeIfPresent(self.applicationRequired, forKey: .applicationRequired)
        try container.encodeNullableIfPresent(self.featuredProductId, forKey: .featuredProductId)
        try container.encodeNullableIfPresent(self.instructions, forKey: .instructions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case applicationQuestions = "application_questions"
        case applicationRequired = "application_required"
        case featuredProductId = "featured_product_id"
        case instructions
    }
}