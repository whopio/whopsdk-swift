import Foundation

/// Starts provisioning a Whop-managed TikTok account. Set the account's `logo` with [Update Account](/api-reference/accounts/update-account) before you call this endpoint. Whop returns an `id` you can use immediately. The rest of the profile appears after provisioning.
public struct CreateTiktokExternalAccount: Codable, Hashable, Sendable {
    /// The account ID, prefixed `biz_`. For an account-scoped API key, omit this field to use its account.
    public let accountId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.accountId, forKey: .accountId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
    }
}