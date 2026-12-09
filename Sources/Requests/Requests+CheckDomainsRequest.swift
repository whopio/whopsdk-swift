import Foundation

extension Requests {
    public struct CheckDomainsRequest: Codable, Hashable, Sendable {
        /// Whether to also start a new pixel audit of a site Whop has audited before. A site is audited at most once an hour, as `pixel.audit.next_check_at` shows. With `domain:read` but not `domain:manage`, the check only starts the audit.
        public let pixelAudit: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            pixelAudit: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.pixelAudit = pixelAudit
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.pixelAudit = try container.decodeIfPresent(Bool.self, forKey: .pixelAudit)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.pixelAudit, forKey: .pixelAudit)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case pixelAudit = "pixel_audit"
        }
    }
}