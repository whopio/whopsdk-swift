import Foundation

public struct CreateSuspensionAppealsRequestSuspensionAppealSubmission: Codable, Hashable, Sendable {
    /// The account IDs and suspension timestamps displayed in the appeal context.
    public let accounts: [CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem]
    /// Optional context for the reviewer.
    public let additionalInformation: String?
    /// What the business sells and what customers receive. Optional with a video. Must contain at least 30 words if provided.
    public let businessDescription: String?
    /// How purchases are delivered and customers supported. Optional with a video. Must contain at least 30 words if provided.
    public let businessFulfillment: String?
    /// Optional explanation of why the suspension should be reconsidered and what changed. Must contain at least 30 words if provided.
    public let businessRemediation: String?
    /// Private file IDs uploaded by the caller, at most 10 MB each. A signed-in caller must include at least one when the context returns receipts.
    public let evidenceFileIds: [String]?
    /// Supporting website links, with or without http or https. Bare domains use https. Stored for reviewers. Never fetched automatically.
    public let evidenceLinks: [String]?
    /// Fulfillment proofs for receipts returned by the context. A signed-in caller must include one for every receipt. An API key caller may omit them.
    public let proofs: [CreateSuspensionAppealsRequestSuspensionAppealSubmissionProofsItem]?
    /// Optional private video file ID, prefixed file_. Upload a recording of at most 50 MB to replace the written answers.
    public let videoFileId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accounts: [CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem],
        additionalInformation: String? = nil,
        businessDescription: String? = nil,
        businessFulfillment: String? = nil,
        businessRemediation: String? = nil,
        evidenceFileIds: [String]? = nil,
        evidenceLinks: [String]? = nil,
        proofs: [CreateSuspensionAppealsRequestSuspensionAppealSubmissionProofsItem]? = nil,
        videoFileId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accounts = accounts
        self.additionalInformation = additionalInformation
        self.businessDescription = businessDescription
        self.businessFulfillment = businessFulfillment
        self.businessRemediation = businessRemediation
        self.evidenceFileIds = evidenceFileIds
        self.evidenceLinks = evidenceLinks
        self.proofs = proofs
        self.videoFileId = videoFileId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accounts = try container.decode([CreateSuspensionAppealsRequestSuspensionAppealSubmissionAccountsItem].self, forKey: .accounts)
        self.additionalInformation = try container.decodeIfPresent(String.self, forKey: .additionalInformation)
        self.businessDescription = try container.decodeIfPresent(String.self, forKey: .businessDescription)
        self.businessFulfillment = try container.decodeIfPresent(String.self, forKey: .businessFulfillment)
        self.businessRemediation = try container.decodeIfPresent(String.self, forKey: .businessRemediation)
        self.evidenceFileIds = try container.decodeIfPresent([String].self, forKey: .evidenceFileIds)
        self.evidenceLinks = try container.decodeIfPresent([String].self, forKey: .evidenceLinks)
        self.proofs = try container.decodeIfPresent([CreateSuspensionAppealsRequestSuspensionAppealSubmissionProofsItem].self, forKey: .proofs)
        self.videoFileId = try container.decodeIfPresent(String.self, forKey: .videoFileId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accounts, forKey: .accounts)
        try container.encodeIfPresent(self.additionalInformation, forKey: .additionalInformation)
        try container.encodeIfPresent(self.businessDescription, forKey: .businessDescription)
        try container.encodeIfPresent(self.businessFulfillment, forKey: .businessFulfillment)
        try container.encodeIfPresent(self.businessRemediation, forKey: .businessRemediation)
        try container.encodeIfPresent(self.evidenceFileIds, forKey: .evidenceFileIds)
        try container.encodeIfPresent(self.evidenceLinks, forKey: .evidenceLinks)
        try container.encodeIfPresent(self.proofs, forKey: .proofs)
        try container.encodeIfPresent(self.videoFileId, forKey: .videoFileId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accounts
        case additionalInformation = "additional_information"
        case businessDescription = "business_description"
        case businessFulfillment = "business_fulfillment"
        case businessRemediation = "business_remediation"
        case evidenceFileIds = "evidence_file_ids"
        case evidenceLinks = "evidence_links"
        case proofs
        case videoFileId = "video_file_id"
    }
}