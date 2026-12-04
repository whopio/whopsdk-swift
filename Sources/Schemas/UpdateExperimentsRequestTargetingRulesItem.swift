import Foundation

public struct UpdateExperimentsRequestTargetingRulesItem: Codable, Hashable, Sendable {
    /// Conditions of the rule. Must not be empty. The rule matches a subject only when all of its conditions match.
    public let conditions: [UpdateExperimentsRequestTargetingRulesItemConditionsItem]
    /// Percentage of matching subjects that this rule lets in, from 0 to 100. Omit it to let in every matching subject. Only `include` rules accept it. Raising it keeps every subject that the rule already lets in.
    public let passPercentage: Double?
    /// What the rule does to the subjects it matches. `include` lets them in. `exclude` keeps them out, even when an `include` rule matches them. Defaults to `include`.
    public let type: UpdateExperimentsRequestTargetingRulesItemType?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        conditions: [UpdateExperimentsRequestTargetingRulesItemConditionsItem],
        passPercentage: Double? = nil,
        type: UpdateExperimentsRequestTargetingRulesItemType? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.conditions = conditions
        self.passPercentage = passPercentage
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conditions = try container.decode([UpdateExperimentsRequestTargetingRulesItemConditionsItem].self, forKey: .conditions)
        self.passPercentage = try container.decodeIfPresent(Double.self, forKey: .passPercentage)
        self.type = try container.decodeIfPresent(UpdateExperimentsRequestTargetingRulesItemType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.conditions, forKey: .conditions)
        try container.encodeIfPresent(self.passPercentage, forKey: .passPercentage)
        try container.encodeIfPresent(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case conditions
        case passPercentage = "pass_percentage"
        case type
    }
}