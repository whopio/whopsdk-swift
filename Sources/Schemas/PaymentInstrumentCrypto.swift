import Foundation

public struct PaymentInstrumentCrypto: Codable, Hashable, Sendable {
    /// The hash of the on-chain transaction that the buyer sent to pay. Use it to find the payment from a hash that the buyer gives you. Null until the payment provider reports the transaction.
    public let transactionHash: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        transactionHash: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.transactionHash = transactionHash
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.transactionHash = try container.decode(Nullable<String>.self, forKey: .transactionHash)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.transactionHash, forKey: .transactionHash)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case transactionHash = "transaction_hash"
    }
}