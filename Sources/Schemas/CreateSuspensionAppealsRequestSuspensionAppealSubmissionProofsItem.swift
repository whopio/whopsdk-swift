import Foundation

public struct CreateSuspensionAppealsRequestSuspensionAppealSubmissionProofsItem: Codable, Hashable, Sendable {
    /// How that purchase was fulfilled. Must contain at least 25 words.
    public let explanation: String
    /// Private file IDs supporting this proof.
    public let fileIds: [String]?
    /// A receipt ID from the context.
    public let receiptId: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        explanation: String,
        fileIds: [String]? = nil,
        receiptId: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.explanation = explanation
        self.fileIds = fileIds
        self.receiptId = receiptId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.explanation = try container.decode(String.self, forKey: .explanation)
        self.fileIds = try container.decodeIfPresent([String].self, forKey: .fileIds)
        self.receiptId = try container.decode(String.self, forKey: .receiptId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.explanation, forKey: .explanation)
        try container.encodeIfPresent(self.fileIds, forKey: .fileIds)
        try container.encode(self.receiptId, forKey: .receiptId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case explanation
        case fileIds = "file_ids"
        case receiptId = "receipt_id"
    }
}