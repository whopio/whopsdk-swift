import Foundation

/// Logo printed at the top of the receipt. Its fields merge with the saved logo. Pass `null` to print no logo.
public struct UpdatePreferencesRequestPosReceiptLogo: Codable, Hashable, Sendable {
    /// File ID of a PNG or JPEG of at most 5 MB, prefixed `file_`. Upload it with [Create File](/api-reference/files/create-file). Pass `null` to print the account logo.
    public let fileId: Nullable<String>?
    /// Size of the printed logo.
    public let size: UpdatePreferencesRequestPosReceiptLogoSize?
    /// Black and white conversion of the logo.
    public let style: UpdatePreferencesRequestPosReceiptLogoStyle?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fileId: Nullable<String>? = nil,
        size: UpdatePreferencesRequestPosReceiptLogoSize? = nil,
        style: UpdatePreferencesRequestPosReceiptLogoStyle? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fileId = fileId
        self.size = size
        self.style = style
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fileId = try container.decodeNullableIfPresent(String.self, forKey: .fileId)
        self.size = try container.decodeIfPresent(UpdatePreferencesRequestPosReceiptLogoSize.self, forKey: .size)
        self.style = try container.decodeIfPresent(UpdatePreferencesRequestPosReceiptLogoStyle.self, forKey: .style)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.fileId, forKey: .fileId)
        try container.encodeIfPresent(self.size, forKey: .size)
        try container.encodeIfPresent(self.style, forKey: .style)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fileId = "file_id"
        case size
        case style
    }
}