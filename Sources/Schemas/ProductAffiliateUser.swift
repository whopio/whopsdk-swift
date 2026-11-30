import Foundation

public struct ProductAffiliateUser: Codable, Hashable, Sendable {
    public let badges: [UserBadge]
    /// The affiliate's email address. Requires the `member:email:read` scope; `null` without it.
    public let email: Nullable<String>
    /// User ID, prefixed `user_`.
    public let id: String
    /// Display name.
    public let name: Nullable<String>
    /// Avatar wrapper. Its `url` is always present, and is a generated placeholder when the user set no picture.
    public let profilePicture: UserProfilePicture
    /// Public username.
    public let username: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        badges: [UserBadge],
        email: Nullable<String>,
        id: String,
        name: Nullable<String>,
        profilePicture: UserProfilePicture,
        username: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.badges = badges
        self.email = email
        self.id = id
        self.name = name
        self.profilePicture = profilePicture
        self.username = username
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.badges = try container.decode([UserBadge].self, forKey: .badges)
        self.email = try container.decode(Nullable<String>.self, forKey: .email)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.profilePicture = try container.decode(UserProfilePicture.self, forKey: .profilePicture)
        self.username = try container.decode(String.self, forKey: .username)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.badges, forKey: .badges)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.profilePicture, forKey: .profilePicture)
        try container.encode(self.username, forKey: .username)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case badges
        case email
        case id
        case name
        case profilePicture = "profile_picture"
        case username
    }
}