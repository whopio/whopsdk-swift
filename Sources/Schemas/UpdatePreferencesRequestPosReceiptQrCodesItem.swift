import Foundation

public struct UpdatePreferencesRequestPosReceiptQrCodesItem: Codable, Hashable, Sendable {
    /// Text printed under the QR code. An empty string prints a default label for the `type`.
    public let label: Nullable<String>?
    /// Destination of the QR code.
    public let type: UpdatePreferencesRequestPosReceiptQrCodesItemType
    /// Social handle or HTTPS link that the QR code opens.
    public let value: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        label: Nullable<String>? = nil,
        type: UpdatePreferencesRequestPosReceiptQrCodesItemType,
        value: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.label = label
        self.type = type
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.label = try container.decodeNullableIfPresent(String.self, forKey: .label)
        self.type = try container.decode(UpdatePreferencesRequestPosReceiptQrCodesItemType.self, forKey: .type)
        self.value = try container.decodeNullableIfPresent(String.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.label, forKey: .label)
        try container.encode(self.type, forKey: .type)
        try container.encodeNullableIfPresent(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case label
        case type
        case value
    }
}