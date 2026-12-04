import Foundation

public struct UpdateExperimentsRequestTargetingRulesItemConditionsItem: Codable, Hashable, Sendable {
    /// Property name or flag key. Required when `type` is `property` or `flag`.
    public let field: Nullable<String>?
    /// Comparison to apply. `any` and `none` test whether the subject's value is in `value`. `eq` and `neq` test equality. `gt`, `gte`, `lt` and `lte` compare numbers, or `major.minor.patch` versions on `property` conditions. A condition never matches a subject that has no value for it.
    public let `operator`: UpdateExperimentsRequestTargetingRulesItemConditionsItemOperator
    /// What the condition matches. `user_id` matches the subject's user ID. `account_id` matches the subject's account ID, prefixed `biz_`. `property` matches the subject property that `field` names. `flag` matches whether the boolean flag that `field` names is on for the subject. Use `eq` with `true` or `false` for a `flag` condition. When that flag is not active, the experiment is off for every subject.
    public let type: UpdateExperimentsRequestTargetingRulesItemConditionsItemType
    public let value: JSONValue
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        field: Nullable<String>? = nil,
        operator: UpdateExperimentsRequestTargetingRulesItemConditionsItemOperator,
        type: UpdateExperimentsRequestTargetingRulesItemConditionsItemType,
        value: JSONValue,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.field = field
        self.operator = `operator`
        self.type = type
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.field = try container.decodeNullableIfPresent(String.self, forKey: .field)
        self.operator = try container.decode(UpdateExperimentsRequestTargetingRulesItemConditionsItemOperator.self, forKey: .operator)
        self.type = try container.decode(UpdateExperimentsRequestTargetingRulesItemConditionsItemType.self, forKey: .type)
        self.value = try container.decode(JSONValue.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.field, forKey: .field)
        try container.encode(self.operator, forKey: .operator)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case field
        case `operator`
        case type
        case value
    }
}