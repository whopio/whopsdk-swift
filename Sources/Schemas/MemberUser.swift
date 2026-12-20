import Foundation

public struct MemberUser: Codable, Hashable, Sendable {
    public let badges: [UserBadge]
    /// The user's city, derived from their IP address. `null` when unknown or the user turned off location sharing.
    public let city: Nullable<String>
    /// The user's country as an ISO 3166-1 alpha-2 code, like `US`, derived from their IP address. `null` when unknown or the user turned off location sharing.
    public let country: Nullable<String>
    /// User ID, prefixed `user_`.
    public let id: String
    /// The user's saved Whop language code, such as `es`. `null` when unset. Omitted in webhooks and without `member:basic:read` on the account.
    public let locale: Nullable<String>?
    /// Display name.
    public let name: Nullable<String>
    /// Avatar wrapper. Its `url` is always present, and is a generated placeholder when the user set no picture.
    public let profilePicture: UserProfilePicture
    /// The user's state or region code, like `CA`, derived from their IP address. `null` when unknown or the user turned off location sharing.
    public let state: Nullable<String>
    /// The user's IP-based IANA time zone, such as `America/Costa_Rica`. `null` when unknown or the user hides their location. Omitted in webhooks and without `member:basic:read` on the account.
    public let timeZone: Nullable<String>?
    /// Public username.
    public let username: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        badges: [UserBadge],
        city: Nullable<String>,
        country: Nullable<String>,
        id: String,
        locale: Nullable<String>? = nil,
        name: Nullable<String>,
        profilePicture: UserProfilePicture,
        state: Nullable<String>,
        timeZone: Nullable<String>? = nil,
        username: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.badges = badges
        self.city = city
        self.country = country
        self.id = id
        self.locale = locale
        self.name = name
        self.profilePicture = profilePicture
        self.state = state
        self.timeZone = timeZone
        self.username = username
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.badges = try container.decode([UserBadge].self, forKey: .badges)
        self.city = try container.decode(Nullable<String>.self, forKey: .city)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.id = try container.decode(String.self, forKey: .id)
        self.locale = try container.decodeNullableIfPresent(String.self, forKey: .locale)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.profilePicture = try container.decode(UserProfilePicture.self, forKey: .profilePicture)
        self.state = try container.decode(Nullable<String>.self, forKey: .state)
        self.timeZone = try container.decodeNullableIfPresent(String.self, forKey: .timeZone)
        self.username = try container.decode(String.self, forKey: .username)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.badges, forKey: .badges)
        try container.encode(self.city, forKey: .city)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.id, forKey: .id)
        try container.encodeNullableIfPresent(self.locale, forKey: .locale)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.profilePicture, forKey: .profilePicture)
        try container.encode(self.state, forKey: .state)
        try container.encodeNullableIfPresent(self.timeZone, forKey: .timeZone)
        try container.encode(self.username, forKey: .username)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case badges
        case city
        case country
        case id
        case locale
        case name
        case profilePicture = "profile_picture"
        case state
        case timeZone = "time_zone"
        case username
    }
}