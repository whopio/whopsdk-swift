import Foundation

/// The buyer's billing details.
public struct CreateDirectRequestBillingDetailsType: Codable, Hashable, Sendable {
    /// The billing address.
    public let address: CreateDirectRequestBillingDetailsAddressType
    /// The buyer's email. Resolves or creates the user the operation is for.
    public let email: String
    /// The name on the card.
    public let name: String
    /// The buyer's phone number in E.164 format.
    public let phone: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        address: CreateDirectRequestBillingDetailsAddressType,
        email: String,
        name: String,
        phone: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.address = address
        self.email = email
        self.name = name
        self.phone = phone
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.address = try container.decode(CreateDirectRequestBillingDetailsAddressType.self, forKey: .address)
        self.email = try container.decode(String.self, forKey: .email)
        self.name = try container.decode(String.self, forKey: .name)
        self.phone = try container.decodeNullableIfPresent(String.self, forKey: .phone)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.address, forKey: .address)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.phone, forKey: .phone)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case address
        case email
        case name
        case phone
    }
}