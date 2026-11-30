import Foundation

public struct AccountAffiliateProgram: Codable, Hashable, Sendable {
    public let applicationQuestions: [AccountAffiliateProgramQuestion]
    /// Whether a person must apply and get approval to become an affiliate of the account.
    public let applicationRequired: Bool
    /// The product the account features for affiliates, prefixed `prod_`. `null` when none is featured.
    public let featuredProductId: Nullable<String>
    /// The instructions the account shows its affiliates on how to promote it. `null` when none are set.
    public let instructions: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        applicationQuestions: [AccountAffiliateProgramQuestion],
        applicationRequired: Bool,
        featuredProductId: Nullable<String>,
        instructions: Nullable<String>,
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
        self.applicationQuestions = try container.decode([AccountAffiliateProgramQuestion].self, forKey: .applicationQuestions)
        self.applicationRequired = try container.decode(Bool.self, forKey: .applicationRequired)
        self.featuredProductId = try container.decode(Nullable<String>.self, forKey: .featuredProductId)
        self.instructions = try container.decode(Nullable<String>.self, forKey: .instructions)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.applicationQuestions, forKey: .applicationQuestions)
        try container.encode(self.applicationRequired, forKey: .applicationRequired)
        try container.encode(self.featuredProductId, forKey: .featuredProductId)
        try container.encode(self.instructions, forKey: .instructions)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case applicationQuestions = "application_questions"
        case applicationRequired = "application_required"
        case featuredProductId = "featured_product_id"
        case instructions
    }
}