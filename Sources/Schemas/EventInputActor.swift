import Foundation

/// The person who did the act, and what you know about them.
public struct EventInputActor: Codable, Hashable, Sendable {
    /// The client's ID for the person, such as the visitor ID of the Whop Pixel. Set it before sign-in and keep it after sign-in.
    public let anonymousId: String?
    /// The person's email address, as given. Send it also when it is only probable. Never send the email address of another person.
    public let email: String?
    /// The person's first name.
    public let firstName: String?
    /// The gender that the person gave.
    public let gender: EventInputActorGender?
    /// The person's Whop user ID, prefixed `user_`.
    public let id: String?
    /// Other IDs of the person, keyed by kind, such as `fbp`, `fbc`, `gclid`, `ttclid` or `external_id`. `external_id` is your own ID for the person. Each key has up to 64 characters.
    public let identifiers: [String: String]?
    /// The person's last name.
    public let lastName: String?
    /// The person's phone number, as given.
    public let phone: String?
    /// The client's ID for the session. Start a new session after 30 minutes with no event, and after 24 hours.
    public let sessionId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        anonymousId: String? = nil,
        email: String? = nil,
        firstName: String? = nil,
        gender: EventInputActorGender? = nil,
        id: String? = nil,
        identifiers: [String: String]? = nil,
        lastName: String? = nil,
        phone: String? = nil,
        sessionId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.anonymousId = anonymousId
        self.email = email
        self.firstName = firstName
        self.gender = gender
        self.id = id
        self.identifiers = identifiers
        self.lastName = lastName
        self.phone = phone
        self.sessionId = sessionId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.anonymousId = try container.decodeIfPresent(String.self, forKey: .anonymousId)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.firstName = try container.decodeIfPresent(String.self, forKey: .firstName)
        self.gender = try container.decodeIfPresent(EventInputActorGender.self, forKey: .gender)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.identifiers = try container.decodeIfPresent([String: String].self, forKey: .identifiers)
        self.lastName = try container.decodeIfPresent(String.self, forKey: .lastName)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.sessionId = try container.decodeIfPresent(String.self, forKey: .sessionId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.anonymousId, forKey: .anonymousId)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.firstName, forKey: .firstName)
        try container.encodeIfPresent(self.gender, forKey: .gender)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.identifiers, forKey: .identifiers)
        try container.encodeIfPresent(self.lastName, forKey: .lastName)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeIfPresent(self.sessionId, forKey: .sessionId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case anonymousId = "anonymous_id"
        case email
        case firstName = "first_name"
        case gender
        case id
        case identifiers
        case lastName = "last_name"
        case phone
        case sessionId = "session_id"
    }
}