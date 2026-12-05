import Foundation

extension Requests {
    public struct ConfirmImportsRequest: Codable, Hashable, Sendable {
        /// Whether imported products are visible on the storefront. Defaults to the value set when the import was created.
        public let productsVisible: Bool?
        /// Which of the import's data types to write. Defaults to all of them.
        public let types: [ConfirmImportsRequestTypesItem]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            productsVisible: Bool? = nil,
            types: [ConfirmImportsRequestTypesItem]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.productsVisible = productsVisible
            self.types = types
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.productsVisible = try container.decodeIfPresent(Bool.self, forKey: .productsVisible)
            self.types = try container.decodeIfPresent([ConfirmImportsRequestTypesItem].self, forKey: .types)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.productsVisible, forKey: .productsVisible)
            try container.encodeIfPresent(self.types, forKey: .types)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case productsVisible = "products_visible"
            case types
        }
    }
}