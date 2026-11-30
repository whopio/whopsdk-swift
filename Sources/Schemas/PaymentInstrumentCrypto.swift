import Foundation

public struct PaymentInstrumentCrypto: Codable, Hashable, Sendable {
    /// Address that the buyer was asked to send `token` to on `network`. Null when the payment provider has not reported it.
    public let depositAddress: Nullable<String>
    /// Name of the blockchain network that the buyer paid on, for example `Base` or `Solana`. Null when the payment provider has not reported it.
    public let network: Nullable<String>
    /// Address of the wallet that sent the payment. A payment from an exchange can come from a shared wallet that is not the buyer's own. Null when the payment provider has not reported it.
    public let senderAddress: Nullable<String>
    /// Symbol of the token that the buyer paid with, for example `USDC`. Null when the payment provider has not reported it.
    public let token: Nullable<String>
    /// Amount of `token` that the payment asked the buyer to send, as a decimal string in whole token units, for example `25.5`. Null when the payment provider has not reported it.
    public let tokenAmount: Nullable<String>
    /// The hash of the on-chain transaction that the buyer sent to pay. Use it to find the payment from a hash that the buyer gives you. Null until the payment provider reports the transaction.
    public let transactionHash: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        depositAddress: Nullable<String>,
        network: Nullable<String>,
        senderAddress: Nullable<String>,
        token: Nullable<String>,
        tokenAmount: Nullable<String>,
        transactionHash: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.depositAddress = depositAddress
        self.network = network
        self.senderAddress = senderAddress
        self.token = token
        self.tokenAmount = tokenAmount
        self.transactionHash = transactionHash
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.depositAddress = try container.decode(Nullable<String>.self, forKey: .depositAddress)
        self.network = try container.decode(Nullable<String>.self, forKey: .network)
        self.senderAddress = try container.decode(Nullable<String>.self, forKey: .senderAddress)
        self.token = try container.decode(Nullable<String>.self, forKey: .token)
        self.tokenAmount = try container.decode(Nullable<String>.self, forKey: .tokenAmount)
        self.transactionHash = try container.decode(Nullable<String>.self, forKey: .transactionHash)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.depositAddress, forKey: .depositAddress)
        try container.encode(self.network, forKey: .network)
        try container.encode(self.senderAddress, forKey: .senderAddress)
        try container.encode(self.token, forKey: .token)
        try container.encode(self.tokenAmount, forKey: .tokenAmount)
        try container.encode(self.transactionHash, forKey: .transactionHash)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case depositAddress = "deposit_address"
        case network
        case senderAddress = "sender_address"
        case token
        case tokenAmount = "token_amount"
        case transactionHash = "transaction_hash"
    }
}