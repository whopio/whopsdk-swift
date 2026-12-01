import Foundation

/// How likely review is to accept the answer sent for this item. Present only in the response to an Update Verification request with `prescreen` set to `true`.
public struct ListVerificationsResponseDataItemRequestedInformationItemPrescreen: Codable, Hashable, Sendable {
    /// How likely review is to accept the answer. `low` means review will probably refuse it.
    public let approvalLikelihood: ListVerificationsResponseDataItemRequestedInformationItemPrescreenApprovalLikelihood
    /// Why the answer got this likelihood, and what to change before you submit it.
    public let description: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        approvalLikelihood: ListVerificationsResponseDataItemRequestedInformationItemPrescreenApprovalLikelihood,
        description: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.approvalLikelihood = approvalLikelihood
        self.description = description
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.approvalLikelihood = try container.decode(ListVerificationsResponseDataItemRequestedInformationItemPrescreenApprovalLikelihood.self, forKey: .approvalLikelihood)
        self.description = try container.decode(String.self, forKey: .description)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.approvalLikelihood, forKey: .approvalLikelihood)
        try container.encode(self.description, forKey: .description)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case approvalLikelihood = "approval_likelihood"
        case description
    }
}