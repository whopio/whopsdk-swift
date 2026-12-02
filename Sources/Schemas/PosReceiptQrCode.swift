import Foundation

public struct PosReceiptQrCode: Codable, Hashable, Sendable {
    /// Text printed under the QR code, up to 40 characters. An empty string prints a default label for the `type`.
    public let label: String
    /// Destination of the QR code. `reviews` and `website` open the account's store page. `instagram`, `tiktok` and `x` open the profile in `value`. `custom` opens the HTTPS link in `value`.
    public let type: PosReceiptQrCodeType
    /// Social handle or HTTPS link that the QR code opens, up to 200 characters. Empty for `reviews` and `website`.
    public let value: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        label: String,
        type: PosReceiptQrCodeType,
        value: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.label = label
        self.type = type
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.label = try container.decode(String.self, forKey: .label)
        self.type = try container.decode(PosReceiptQrCodeType.self, forKey: .type)
        self.value = try container.decode(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.label, forKey: .label)
        try container.encode(self.type, forKey: .type)
        try container.encode(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case label
        case type
        case value
    }
}