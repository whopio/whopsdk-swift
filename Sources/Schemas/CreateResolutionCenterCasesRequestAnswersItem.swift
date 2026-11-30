import Foundation

public struct CreateResolutionCenterCasesRequestAnswersItem: Codable, Hashable, Sendable {
    /// Up to 5 files for this answer, by existing file `id` or `direct_upload_id`.
    public let attachments: [CreateResolutionCenterCasesRequestAnswersItemAttachmentsItem]?
    /// The question this answers.
    public let question: CreateResolutionCenterCasesRequestAnswersItemQuestion
    /// The answer, up to 500 characters. A choice question takes one of its fixed values, and `contacted_on` takes an ISO 8601 date. `purchased`, `missing_items`, `promised`, `received_instead`, `quality_issue` and `merchant_reply` need at least 20 characters.
    public let value: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        attachments: [CreateResolutionCenterCasesRequestAnswersItemAttachmentsItem]? = nil,
        question: CreateResolutionCenterCasesRequestAnswersItemQuestion,
        value: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.attachments = attachments
        self.question = question
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attachments = try container.decodeIfPresent([CreateResolutionCenterCasesRequestAnswersItemAttachmentsItem].self, forKey: .attachments)
        self.question = try container.decode(CreateResolutionCenterCasesRequestAnswersItemQuestion.self, forKey: .question)
        self.value = try container.decodeIfPresent(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.attachments, forKey: .attachments)
        try container.encode(self.question, forKey: .question)
        try container.encodeIfPresent(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case attachments
        case question
        case value
    }
}