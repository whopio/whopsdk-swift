import Foundation

public struct UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItem: Codable, Hashable, Sendable {
    /// The input type of the answer. Required for a new question.
    public let fieldType: UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItemFieldType?
    /// The ID of one of the account's questions, prefixed `field_`. Fields you leave out keep their values. An ID the account doesn't have is a `400`.
    public let id: Nullable<String>?
    /// The question, shown as the field label. Required for a new question.
    public let name: String?
    /// Placeholder text shown in the empty field. Pass `null` to clear it.
    public let placeholder: Nullable<String>?
    /// Whether an answer is required. Defaults to `true` for a new question.
    public let required: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fieldType: UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItemFieldType? = nil,
        id: Nullable<String>? = nil,
        name: String? = nil,
        placeholder: Nullable<String>? = nil,
        required: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fieldType = fieldType
        self.id = id
        self.name = name
        self.placeholder = placeholder
        self.required = required
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fieldType = try container.decodeIfPresent(UpdatePreferencesRequestAffiliateProgramApplicationQuestionsItemFieldType.self, forKey: .fieldType)
        self.id = try container.decodeNullableIfPresent(String.self, forKey: .id)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.placeholder = try container.decodeNullableIfPresent(String.self, forKey: .placeholder)
        self.required = try container.decodeIfPresent(Bool.self, forKey: .required)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.fieldType, forKey: .fieldType)
        try container.encodeNullableIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.placeholder, forKey: .placeholder)
        try container.encodeIfPresent(self.required, forKey: .required)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fieldType = "field_type"
        case id
        case name
        case placeholder
        case required
    }
}