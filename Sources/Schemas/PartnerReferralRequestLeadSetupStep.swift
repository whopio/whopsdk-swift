import Foundation

public struct PartnerReferralRequestLeadSetupStep: Codable, Hashable, Sendable {
    /// The setup step. `kyc` is identity or business verification. `checkout_limit` is a higher checkout price limit.
    public let action: PartnerReferralRequestLeadSetupStepAction
    /// `incomplete` until Whop approves the step for the business. `completed` when Whop approved it and the partner is not credited for it. `activated` when Whop approved it and the partner helped with it.
    public let status: PartnerReferralRequestLeadSetupStepStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        action: PartnerReferralRequestLeadSetupStepAction,
        status: PartnerReferralRequestLeadSetupStepStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.action = action
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.action = try container.decode(PartnerReferralRequestLeadSetupStepAction.self, forKey: .action)
        self.status = try container.decode(PartnerReferralRequestLeadSetupStepStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.action, forKey: .action)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case action
        case status
    }
}