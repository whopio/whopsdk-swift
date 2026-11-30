import Foundation

extension Requests {
    public struct GenerateDocumentUrlVerificationsRequest: Codable, Hashable, Sendable {
        /// Image to download: the `front` or `back` of the identity document, or the `selfie`. A passport has no `back`.
        public let document: GenerateDocumentUrlVerificationsRequestDocument
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            document: GenerateDocumentUrlVerificationsRequestDocument,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.document = document
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.document = try container.decode(GenerateDocumentUrlVerificationsRequestDocument.self, forKey: .document)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.document, forKey: .document)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case document
        }
    }
}