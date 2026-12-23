import Foundation

extension Requests {
    public struct CancelInvoicesRequest: Codable, Hashable, Sendable {
        /// How to cancel the invoice: `void`, `uncollectible`, or `close`.
        public let cancellationMode: CancelInvoicesRequestCancellationMode
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            cancellationMode: CancelInvoicesRequestCancellationMode,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.cancellationMode = cancellationMode
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.cancellationMode = try container.decode(CancelInvoicesRequestCancellationMode.self, forKey: .cancellationMode)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.cancellationMode, forKey: .cancellationMode)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case cancellationMode = "cancellation_mode"
        }
    }
}