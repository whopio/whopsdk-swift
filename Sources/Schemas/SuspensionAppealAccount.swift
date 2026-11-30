import Foundation

public struct SuspensionAppealAccount: Codable, Hashable, Sendable {
    /// The account name at submission.
    public let displayName: String
    /// When this suspended account can pay out its balance to its own payout method, as an ISO 8601 timestamp. A dispute can move it later. `null` before submission, when the account is not suspended, and when its suspension holds the balance.
    public let fundsReleaseAt: Nullable<String>
    /// Whole days from `suspended_at` until this suspended account can pay out its balance. A dispute can move it later. `null` whenever `funds_release_at` is `null`.
    public let fundsReleaseDays: Nullable<Int>
    /// The personal account (user_) or business (biz_) covered by the appeal.
    public let id: String
    /// The appeal outcome for this account, or null before submission.
    public let status: Nullable<SuspensionAppealAccountStatus>
    /// When this suspension began, as an ISO 8601 timestamp.
    public let suspendedAt: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        displayName: String,
        fundsReleaseAt: Nullable<String>,
        fundsReleaseDays: Nullable<Int>,
        id: String,
        status: Nullable<SuspensionAppealAccountStatus>,
        suspendedAt: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.displayName = displayName
        self.fundsReleaseAt = fundsReleaseAt
        self.fundsReleaseDays = fundsReleaseDays
        self.id = id
        self.status = status
        self.suspendedAt = suspendedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.displayName = try container.decode(String.self, forKey: .displayName)
        self.fundsReleaseAt = try container.decode(Nullable<String>.self, forKey: .fundsReleaseAt)
        self.fundsReleaseDays = try container.decode(Nullable<Int>.self, forKey: .fundsReleaseDays)
        self.id = try container.decode(String.self, forKey: .id)
        self.status = try container.decode(Nullable<SuspensionAppealAccountStatus>.self, forKey: .status)
        self.suspendedAt = try container.decode(Nullable<String>.self, forKey: .suspendedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.displayName, forKey: .displayName)
        try container.encode(self.fundsReleaseAt, forKey: .fundsReleaseAt)
        try container.encode(self.fundsReleaseDays, forKey: .fundsReleaseDays)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.suspendedAt, forKey: .suspendedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case displayName = "display_name"
        case fundsReleaseAt = "funds_release_at"
        case fundsReleaseDays = "funds_release_days"
        case id
        case status
        case suspendedAt = "suspended_at"
    }
}