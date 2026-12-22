import Foundation

public struct PaymentRuleField: Codable, Hashable, Sendable {
    public let actions: [PaymentRuleFieldActionsItem]
    /// The payment attribute this condition reads. A rule that reads `user_age_hours` must also have a condition on a different field.
    public let field: PaymentRuleFieldField
    /// The largest value this field accepts, or `null` when the field is not numeric.
    public let maximum: Nullable<Int>
    /// The smallest value this field accepts, or `null` when the field is not numeric.
    public let minimum: Nullable<Int>
    public let operators: [PaymentRuleFieldOperatorsItem]
    public let options: Nullable<[PaymentRuleFieldOption]>
    /// When a rule on this field runs. An `after_authorization` field reads the bank's answer, so its rule runs after the bank authorizes the card. A rule cannot mix fields from both stages.
    public let stage: PaymentRuleFieldStage
    /// The type of value this field compares against.
    public let type: PaymentRuleFieldType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        actions: [PaymentRuleFieldActionsItem],
        field: PaymentRuleFieldField,
        maximum: Nullable<Int>,
        minimum: Nullable<Int>,
        operators: [PaymentRuleFieldOperatorsItem],
        options: Nullable<[PaymentRuleFieldOption]>,
        stage: PaymentRuleFieldStage,
        type: PaymentRuleFieldType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.actions = actions
        self.field = field
        self.maximum = maximum
        self.minimum = minimum
        self.operators = operators
        self.options = options
        self.stage = stage
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.actions = try container.decode([PaymentRuleFieldActionsItem].self, forKey: .actions)
        self.field = try container.decode(PaymentRuleFieldField.self, forKey: .field)
        self.maximum = try container.decode(Nullable<Int>.self, forKey: .maximum)
        self.minimum = try container.decode(Nullable<Int>.self, forKey: .minimum)
        self.operators = try container.decode([PaymentRuleFieldOperatorsItem].self, forKey: .operators)
        self.options = try container.decode(Nullable<[PaymentRuleFieldOption]>.self, forKey: .options)
        self.stage = try container.decode(PaymentRuleFieldStage.self, forKey: .stage)
        self.type = try container.decode(PaymentRuleFieldType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.actions, forKey: .actions)
        try container.encode(self.field, forKey: .field)
        try container.encode(self.maximum, forKey: .maximum)
        try container.encode(self.minimum, forKey: .minimum)
        try container.encode(self.operators, forKey: .operators)
        try container.encode(self.options, forKey: .options)
        try container.encode(self.stage, forKey: .stage)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case actions
        case field
        case maximum
        case minimum
        case operators
        case options
        case stage
        case type
    }
}