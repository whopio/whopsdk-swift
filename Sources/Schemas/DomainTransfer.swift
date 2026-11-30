import Foundation

public struct DomainTransfer: Codable, Hashable, Sendable {
    /// The code that takes the domain, shown while `state` is `ready`. For an `internal` move it starts `whop_dt_`. The receiving Whop account enters it as `registration.auth_code` when it creates or updates the domain. For an `external` move it is the registrar's auth code, which you give to the new registrar. Only a single-domain response shows it, and only to a caller who can manage the domain. Otherwise it is `null`.
    public let code: Nullable<String>
    /// Where the domain is moving. `internal` is another Whop account. `external` is another registrar.
    public let destination: DomainTransferDestination
    /// `ready` while the code waits to be used. For `internal`, `pending` once another account uses it. Whop then removes the domain's email, Apple Pay and pixel from this account. Then it moves the registration and removes the domain from this account. For `external`, `pending` while Whop unlocks the domain at its registrar and turns off everything Whop runs on it. The domain leaves this account when the transfer completes. `releasing` while Whop turns the transfer off.
    public let state: DomainTransferState
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: Nullable<String>,
        destination: DomainTransferDestination,
        state: DomainTransferState,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.destination = destination
        self.state = state
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(Nullable<String>.self, forKey: .code)
        self.destination = try container.decode(DomainTransferDestination.self, forKey: .destination)
        self.state = try container.decode(DomainTransferState.self, forKey: .state)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.destination, forKey: .destination)
        try container.encode(self.state, forKey: .state)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case destination
        case state
    }
}