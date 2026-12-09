import Foundation

public struct DomainPixel: Codable, Hashable, Sendable {
    /// The latest audit of what the domain's site reports to the Whop pixel about visits and sales, with what to fix. Checking the domain with `pixel_audit` starts a new one. `null` when the site has no audit, or in a list of domains.
    public let audit: Nullable<DomainPixelAudit>
    /// `ready` while the Whop pixel recorded a page view on the domain in the last 7 days. `pending` until a pixel you asked for records its first one, and `action_required` once it goes 7 days without one. Its issue says what to do. `null` when the domain keeps an audit but isn't tracked with the pixel.
    public let state: Nullable<DomainPixelState>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        audit: Nullable<DomainPixelAudit>,
        state: Nullable<DomainPixelState>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.audit = audit
        self.state = state
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.audit = try container.decode(Nullable<DomainPixelAudit>.self, forKey: .audit)
        self.state = try container.decode(Nullable<DomainPixelState>.self, forKey: .state)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.audit, forKey: .audit)
        try container.encode(self.state, forKey: .state)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case audit
        case state
    }
}