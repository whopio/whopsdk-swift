import Foundation

public struct ResolutionCenterCaseAnswer: Codable, Hashable, Sendable {
    public let attachments: [ResolutionAttachment]
    /// Unique identifier for the answer, prefixed `inrqi_`.
    public let id: String
    /// The question this answers. Which questions a case asks depends on its `reason` and on earlier answers.
    public let question: ResolutionCenterCaseAnswerQuestion
    /// The customer's answer. Choice questions hold one of their fixed values, and `contacted_on` holds an ISO 8601 date. `null` when an optional question was skipped.
    public let value: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        attachments: [ResolutionAttachment],
        id: String,
        question: ResolutionCenterCaseAnswerQuestion,
        value: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.attachments = attachments
        self.id = id
        self.question = question
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attachments = try container.decode([ResolutionAttachment].self, forKey: .attachments)
        self.id = try container.decode(String.self, forKey: .id)
        self.question = try container.decode(ResolutionCenterCaseAnswerQuestion.self, forKey: .question)
        self.value = try container.decode(Nullable<String>.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.attachments, forKey: .attachments)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.question, forKey: .question)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case attachments
        case id
        case question
        case value
    }
}