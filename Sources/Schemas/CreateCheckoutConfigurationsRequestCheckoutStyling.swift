import Foundation

/// Checkout appearance over the variant's and account's: hex colors, a font key and a corner shape.
public struct CreateCheckoutConfigurationsRequestCheckoutStyling: Codable, Hashable, Sendable {
    public let backgroundColor: Nullable<String>?
    public let borderStyle: Nullable<CreateCheckoutConfigurationsRequestCheckoutStylingBorderStyle>?
    public let buttonColor: Nullable<String>?
    /// One of `system`, `roboto`, `open_sans`.
    public let fontFamily: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        backgroundColor: Nullable<String>? = nil,
        borderStyle: Nullable<CreateCheckoutConfigurationsRequestCheckoutStylingBorderStyle>? = nil,
        buttonColor: Nullable<String>? = nil,
        fontFamily: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.backgroundColor = backgroundColor
        self.borderStyle = borderStyle
        self.buttonColor = buttonColor
        self.fontFamily = fontFamily
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.backgroundColor = try container.decodeNullableIfPresent(String.self, forKey: .backgroundColor)
        self.borderStyle = try container.decodeNullableIfPresent(CreateCheckoutConfigurationsRequestCheckoutStylingBorderStyle.self, forKey: .borderStyle)
        self.buttonColor = try container.decodeNullableIfPresent(String.self, forKey: .buttonColor)
        self.fontFamily = try container.decodeNullableIfPresent(String.self, forKey: .fontFamily)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.backgroundColor, forKey: .backgroundColor)
        try container.encodeNullableIfPresent(self.borderStyle, forKey: .borderStyle)
        try container.encodeNullableIfPresent(self.buttonColor, forKey: .buttonColor)
        try container.encodeNullableIfPresent(self.fontFamily, forKey: .fontFamily)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case backgroundColor = "background_color"
        case borderStyle = "border_style"
        case buttonColor = "button_color"
        case fontFamily = "font_family"
    }
}