import Foundation

extension Requests {
    public struct UpdateMembersRequest: Codable, Hashable, Sendable {
        /// What's linked to this customer on other platforms. Replaces the list, and `[]` unlinks everything. A customer can have one `chat`, a Slack channel shared with the customer's Slack workspace, linked through your own Slack account so replies post as you. An entry another teammate linked must come back unchanged. List the channels with `GET /external_accounts/{id}/resources`. Requires `member:manage`.
        public let externalResources: [UpdateMembersRequestExternalResourcesItem]?
        /// Your own key-value data on this member. Up to 50 keys of at most 100 characters. Values are strings of at most 500 characters, numbers, `true`, `false`, or `null`. At most 200 KB. Replaces existing metadata, and `null` clears it. Requires `member:manage`.
        public let metadata: Nullable<[String: Nullable<UpdateMembersRequestMetadataValue>]>?
        /// The name invoices show for this member, in place of the user's own. `null` clears it. Requires `member:manage`.
        public let name: Nullable<String>?
        /// `unsubscribed` to opt out of the account's marketing, `null` to opt back in. Only the member can set it, with `user:notifications:update`.
        public let unsubscribeStatus: Nullable<UpdateMembersRequestUnsubscribeStatus>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            externalResources: [UpdateMembersRequestExternalResourcesItem]? = nil,
            metadata: Nullable<[String: Nullable<UpdateMembersRequestMetadataValue>]>? = nil,
            name: Nullable<String>? = nil,
            unsubscribeStatus: Nullable<UpdateMembersRequestUnsubscribeStatus>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.externalResources = externalResources
            self.metadata = metadata
            self.name = name
            self.unsubscribeStatus = unsubscribeStatus
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.externalResources = try container.decodeIfPresent([UpdateMembersRequestExternalResourcesItem].self, forKey: .externalResources)
            self.metadata = try container.decodeNullableIfPresent([String: Nullable<UpdateMembersRequestMetadataValue>].self, forKey: .metadata)
            self.name = try container.decodeNullableIfPresent(String.self, forKey: .name)
            self.unsubscribeStatus = try container.decodeNullableIfPresent(UpdateMembersRequestUnsubscribeStatus.self, forKey: .unsubscribeStatus)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.externalResources, forKey: .externalResources)
            try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
            try container.encodeNullableIfPresent(self.name, forKey: .name)
            try container.encodeNullableIfPresent(self.unsubscribeStatus, forKey: .unsubscribeStatus)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case externalResources = "external_resources"
            case metadata
            case name
            case unsubscribeStatus = "unsubscribe_status"
        }
    }
}