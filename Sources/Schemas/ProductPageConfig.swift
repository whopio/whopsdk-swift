import Foundation

public struct ProductPageConfig: Codable, Hashable, Sendable {
    /// Accent color of the product page. `null` when the product page uses the default color.
    public let accentColor: Nullable<ProductPageConfigAccentColor>
    /// Whether the product page shows customer reviews.
    public let showReviews: Bool
    /// Whether the product page shows a sale banner above the page.
    public let showSaleBanner: Bool
    /// Discount the product page shows next to a struck-through price, as a percent, where `20` means 20%. `null` when no discount is shown.
    public let strikeThroughPercentage: Nullable<Double>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accentColor: Nullable<ProductPageConfigAccentColor>,
        showReviews: Bool,
        showSaleBanner: Bool,
        strikeThroughPercentage: Nullable<Double>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accentColor = accentColor
        self.showReviews = showReviews
        self.showSaleBanner = showSaleBanner
        self.strikeThroughPercentage = strikeThroughPercentage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accentColor = try container.decode(Nullable<ProductPageConfigAccentColor>.self, forKey: .accentColor)
        self.showReviews = try container.decode(Bool.self, forKey: .showReviews)
        self.showSaleBanner = try container.decode(Bool.self, forKey: .showSaleBanner)
        self.strikeThroughPercentage = try container.decode(Nullable<Double>.self, forKey: .strikeThroughPercentage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accentColor, forKey: .accentColor)
        try container.encode(self.showReviews, forKey: .showReviews)
        try container.encode(self.showSaleBanner, forKey: .showSaleBanner)
        try container.encode(self.strikeThroughPercentage, forKey: .strikeThroughPercentage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accentColor = "accent_color"
        case showReviews = "show_reviews"
        case showSaleBanner = "show_sale_banner"
        case strikeThroughPercentage = "strike_through_percentage"
    }
}