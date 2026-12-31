import Foundation

extension Requests {
    public struct CreateMailingAddressesRequest: Codable, Hashable, Sendable {
        /// City name.
        public let city: String
        /// ISO 3166-1 alpha-2 country code, such as `US`.
        public let country: String
        /// First line of the street address.
        public let line1: String
        /// Second line of the street address, such as an apartment or suite.
        public let line2: Nullable<String>?
        /// The member the address is for, prefixed `mber_`.
        public let memberId: String
        /// The recipient's full name.
        public let name: Nullable<String>?
        /// Postal or ZIP code. Required in countries that use one.
        public let postalCode: Nullable<String>?
        /// State, province, or region code, such as `CA`.
        public let state: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            city: String,
            country: String,
            line1: String,
            line2: Nullable<String>? = nil,
            memberId: String,
            name: Nullable<String>? = nil,
            postalCode: Nullable<String>? = nil,
            state: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.city = city
            self.country = country
            self.line1 = line1
            self.line2 = line2
            self.memberId = memberId
            self.name = name
            self.postalCode = postalCode
            self.state = state
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.city = try container.decode(String.self, forKey: .city)
            self.country = try container.decode(String.self, forKey: .country)
            self.line1 = try container.decode(String.self, forKey: .line1)
            self.line2 = try container.decodeNullableIfPresent(String.self, forKey: .line2)
            self.memberId = try container.decode(String.self, forKey: .memberId)
            self.name = try container.decodeNullableIfPresent(String.self, forKey: .name)
            self.postalCode = try container.decodeNullableIfPresent(String.self, forKey: .postalCode)
            self.state = try container.decodeNullableIfPresent(String.self, forKey: .state)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.city, forKey: .city)
            try container.encode(self.country, forKey: .country)
            try container.encode(self.line1, forKey: .line1)
            try container.encodeNullableIfPresent(self.line2, forKey: .line2)
            try container.encode(self.memberId, forKey: .memberId)
            try container.encodeNullableIfPresent(self.name, forKey: .name)
            try container.encodeNullableIfPresent(self.postalCode, forKey: .postalCode)
            try container.encodeNullableIfPresent(self.state, forKey: .state)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case city
            case country
            case line1
            case line2
            case memberId = "member_id"
            case name
            case postalCode = "postal_code"
            case state
        }
    }
}