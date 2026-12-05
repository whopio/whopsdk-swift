import Foundation

extension Requests {
    public struct CreateImportsRequest: Codable, Hashable, Sendable {
        /// The account to import into, prefixed `biz_`.
        public let accountId: String
        /// The uploaded export files: the IDs of files uploaded through the files API. Required for file sources (`jobber`, `housecall_pro`, `servicetitan`, `csv_customers`).
        public let fileIds: [String]?
        /// Whether imported products are visible on the storefront.
        public let productsVisible: Bool?
        /// Where to import from. File sources (`jobber`, `housecall_pro`, `servicetitan`, `csv_customers`) take `file_ids`, store sources like `shopify` take `url`, and `stripe` takes neither.
        public let source: CreateImportsRequestSource
        /// Which data types to preview. Defaults to all the source has.
        public let types: [CreateImportsRequestTypesItem]?
        /// The store or creator page address. Required for store sources (every source except the file sources and `stripe`).
        public let url: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String,
            fileIds: [String]? = nil,
            productsVisible: Bool? = nil,
            source: CreateImportsRequestSource,
            types: [CreateImportsRequestTypesItem]? = nil,
            url: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.fileIds = fileIds
            self.productsVisible = productsVisible
            self.source = source
            self.types = types
            self.url = url
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decode(String.self, forKey: .accountId)
            self.fileIds = try container.decodeIfPresent([String].self, forKey: .fileIds)
            self.productsVisible = try container.decodeIfPresent(Bool.self, forKey: .productsVisible)
            self.source = try container.decode(CreateImportsRequestSource.self, forKey: .source)
            self.types = try container.decodeIfPresent([CreateImportsRequestTypesItem].self, forKey: .types)
            self.url = try container.decodeIfPresent(String.self, forKey: .url)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.accountId, forKey: .accountId)
            try container.encodeIfPresent(self.fileIds, forKey: .fileIds)
            try container.encodeIfPresent(self.productsVisible, forKey: .productsVisible)
            try container.encode(self.source, forKey: .source)
            try container.encodeIfPresent(self.types, forKey: .types)
            try container.encodeIfPresent(self.url, forKey: .url)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case fileIds = "file_ids"
            case productsVisible = "products_visible"
            case source
            case types
            case url
        }
    }
}