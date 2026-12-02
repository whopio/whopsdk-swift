import Foundation

public struct PosReceiptLogo: Codable, Hashable, Sendable {
    /// File ID of the uploaded logo, prefixed `file_`. `null` when the receipt prints the account logo.
    public let fileId: Nullable<String>
    /// Link to download the uploaded logo. `null` when the receipt prints the account logo.
    public let fileUrl: Nullable<String>
    /// Size of the printed logo.
    public let size: PosReceiptLogoSize
    /// Black and white conversion of the logo. `shaded` keeps gray tones as dots. `sharp` prints each pixel black or white.
    public let style: PosReceiptLogoStyle
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        fileId: Nullable<String>,
        fileUrl: Nullable<String>,
        size: PosReceiptLogoSize,
        style: PosReceiptLogoStyle,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.fileId = fileId
        self.fileUrl = fileUrl
        self.size = size
        self.style = style
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fileId = try container.decode(Nullable<String>.self, forKey: .fileId)
        self.fileUrl = try container.decode(Nullable<String>.self, forKey: .fileUrl)
        self.size = try container.decode(PosReceiptLogoSize.self, forKey: .size)
        self.style = try container.decode(PosReceiptLogoStyle.self, forKey: .style)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.fileId, forKey: .fileId)
        try container.encode(self.fileUrl, forKey: .fileUrl)
        try container.encode(self.size, forKey: .size)
        try container.encode(self.style, forKey: .style)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case fileId = "file_id"
        case fileUrl = "file_url"
        case size
        case style
    }
}