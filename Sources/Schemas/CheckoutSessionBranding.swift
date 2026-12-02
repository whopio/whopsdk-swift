import Foundation

public struct CheckoutSessionBranding: Codable, Hashable, Sendable {
    /// Page background, as a `#rrggbb` hex color.
    public let backgroundColor: Nullable<String>
    /// `black` or `white`, whichever reads against the background.
    public let backgroundTextColor: Nullable<String>
    /// The corner style the seller chose.
    public let borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>
    /// Pay button fill, as a `#rrggbb` hex color.
    public let buttonColor: Nullable<String>
    /// The CSS `border-radius` for buttons at that border style.
    public let buttonRadius: Nullable<String>
    /// `black` or `white`, whichever reads against the button.
    public let buttonTextColor: Nullable<String>
    /// The CSS `border-radius` for containers at that border style.
    public let containerRadius: Nullable<String>
    /// The font the seller chose.
    public let fontFamily: Nullable<CheckoutSessionBrandingFontFamily>
    /// The stylesheet to load for that font, or `null` for the system font.
    public let fontUrl: Nullable<String>
    /// The CSS `border-radius` for inputs at that border style.
    public let inputRadius: Nullable<String>
    /// The CSS `font-family` value for that font, or `null` for the system font.
    public let resolvedFontFamily: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        backgroundColor: Nullable<String>,
        backgroundTextColor: Nullable<String>,
        borderStyle: Nullable<CheckoutSessionBrandingBorderStyle>,
        buttonColor: Nullable<String>,
        buttonRadius: Nullable<String>,
        buttonTextColor: Nullable<String>,
        containerRadius: Nullable<String>,
        fontFamily: Nullable<CheckoutSessionBrandingFontFamily>,
        fontUrl: Nullable<String>,
        inputRadius: Nullable<String>,
        resolvedFontFamily: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.backgroundColor = backgroundColor
        self.backgroundTextColor = backgroundTextColor
        self.borderStyle = borderStyle
        self.buttonColor = buttonColor
        self.buttonRadius = buttonRadius
        self.buttonTextColor = buttonTextColor
        self.containerRadius = containerRadius
        self.fontFamily = fontFamily
        self.fontUrl = fontUrl
        self.inputRadius = inputRadius
        self.resolvedFontFamily = resolvedFontFamily
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.backgroundColor = try container.decode(Nullable<String>.self, forKey: .backgroundColor)
        self.backgroundTextColor = try container.decode(Nullable<String>.self, forKey: .backgroundTextColor)
        self.borderStyle = try container.decode(Nullable<CheckoutSessionBrandingBorderStyle>.self, forKey: .borderStyle)
        self.buttonColor = try container.decode(Nullable<String>.self, forKey: .buttonColor)
        self.buttonRadius = try container.decode(Nullable<String>.self, forKey: .buttonRadius)
        self.buttonTextColor = try container.decode(Nullable<String>.self, forKey: .buttonTextColor)
        self.containerRadius = try container.decode(Nullable<String>.self, forKey: .containerRadius)
        self.fontFamily = try container.decode(Nullable<CheckoutSessionBrandingFontFamily>.self, forKey: .fontFamily)
        self.fontUrl = try container.decode(Nullable<String>.self, forKey: .fontUrl)
        self.inputRadius = try container.decode(Nullable<String>.self, forKey: .inputRadius)
        self.resolvedFontFamily = try container.decode(Nullable<String>.self, forKey: .resolvedFontFamily)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.backgroundColor, forKey: .backgroundColor)
        try container.encode(self.backgroundTextColor, forKey: .backgroundTextColor)
        try container.encode(self.borderStyle, forKey: .borderStyle)
        try container.encode(self.buttonColor, forKey: .buttonColor)
        try container.encode(self.buttonRadius, forKey: .buttonRadius)
        try container.encode(self.buttonTextColor, forKey: .buttonTextColor)
        try container.encode(self.containerRadius, forKey: .containerRadius)
        try container.encode(self.fontFamily, forKey: .fontFamily)
        try container.encode(self.fontUrl, forKey: .fontUrl)
        try container.encode(self.inputRadius, forKey: .inputRadius)
        try container.encode(self.resolvedFontFamily, forKey: .resolvedFontFamily)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case backgroundColor = "background_color"
        case backgroundTextColor = "background_text_color"
        case borderStyle = "border_style"
        case buttonColor = "button_color"
        case buttonRadius = "button_radius"
        case buttonTextColor = "button_text_color"
        case containerRadius = "container_radius"
        case fontFamily = "font_family"
        case fontUrl = "font_url"
        case inputRadius = "input_radius"
        case resolvedFontFamily = "resolved_font_family"
    }
}