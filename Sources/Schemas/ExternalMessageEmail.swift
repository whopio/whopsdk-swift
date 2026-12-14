import Foundation

public struct ExternalMessageEmail: Codable, Hashable, Sendable {
    /// When the recipient first clicked a link in the email, as an ISO 8601 timestamp. `null` when no click was reported.
    public let clickedAt: Nullable<String>
    /// The address the email was sent from.
    public let fromAddress: Nullable<String>
    /// The email's ID, prefixed `emsg_`.
    public let id: String
    /// Always `email_message`.
    public let object: ExternalMessageEmailObject
    /// When the recipient first opened the email, as an ISO 8601 timestamp. `null` when no open was reported.
    public let openedAt: Nullable<String>
    /// The delivery status for this email.
    public let status: ExternalMessageEmailStatus
    /// The email's subject.
    public let subject: Nullable<String>
    /// The address of the recipient this message is for.
    public let toAddress: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        clickedAt: Nullable<String>,
        fromAddress: Nullable<String>,
        id: String,
        object: ExternalMessageEmailObject,
        openedAt: Nullable<String>,
        status: ExternalMessageEmailStatus,
        subject: Nullable<String>,
        toAddress: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.clickedAt = clickedAt
        self.fromAddress = fromAddress
        self.id = id
        self.object = object
        self.openedAt = openedAt
        self.status = status
        self.subject = subject
        self.toAddress = toAddress
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.clickedAt = try container.decode(Nullable<String>.self, forKey: .clickedAt)
        self.fromAddress = try container.decode(Nullable<String>.self, forKey: .fromAddress)
        self.id = try container.decode(String.self, forKey: .id)
        self.object = try container.decode(ExternalMessageEmailObject.self, forKey: .object)
        self.openedAt = try container.decode(Nullable<String>.self, forKey: .openedAt)
        self.status = try container.decode(ExternalMessageEmailStatus.self, forKey: .status)
        self.subject = try container.decode(Nullable<String>.self, forKey: .subject)
        self.toAddress = try container.decode(Nullable<String>.self, forKey: .toAddress)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.clickedAt, forKey: .clickedAt)
        try container.encode(self.fromAddress, forKey: .fromAddress)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.openedAt, forKey: .openedAt)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.subject, forKey: .subject)
        try container.encode(self.toAddress, forKey: .toAddress)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case clickedAt = "clicked_at"
        case fromAddress = "from_address"
        case id
        case object
        case openedAt = "opened_at"
        case status
        case subject
        case toAddress = "to_address"
    }
}