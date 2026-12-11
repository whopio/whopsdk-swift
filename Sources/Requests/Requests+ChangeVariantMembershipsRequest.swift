import Foundation

extension Requests {
    public struct ChangeVariantMembershipsRequest: Codable, Hashable, Sendable {
        /// Use charge_now to charge the upgrade price difference for the rest of the current period. This requires payment:charge. Clear any scheduled variant change before using charge_now. Use none to switch without charging proration.
        public let prorationBehavior: ChangeVariantMembershipsRequestProrationBehavior?
        /// The ID of the new variant, prefixed `plan_`.
        public let variantId: String
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            prorationBehavior: ChangeVariantMembershipsRequestProrationBehavior? = nil,
            variantId: String,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.prorationBehavior = prorationBehavior
            self.variantId = variantId
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.prorationBehavior = try container.decodeIfPresent(ChangeVariantMembershipsRequestProrationBehavior.self, forKey: .prorationBehavior)
            self.variantId = try container.decode(String.self, forKey: .variantId)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.prorationBehavior, forKey: .prorationBehavior)
            try container.encode(self.variantId, forKey: .variantId)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case prorationBehavior = "proration_behavior"
            case variantId = "variant_id"
        }
    }
}