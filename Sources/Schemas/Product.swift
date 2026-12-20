import Foundation

public struct Product: Codable, Hashable, Sendable {
    /// Account that sells this product.
    public let account: Nullable<[String: JSONValue]>
    /// Average star rating across published reviews for this product, from `1.0` to `5.0`. Returns `0.0` when no published-review rating is available.
    public let averageReviewRating: Double
    /// Business type the product belongs to. It comes from the product's category, and is the account's own business type when the category allows it. See the [business types and industries glossary](/api-reference/accounts/account#business-types-and-industries-glossary) for valid values. `null` when neither is classified.
    public let businessType: Nullable<String>
    /// Whether checkout collects a shipping address, so the product ships physically. Fulfillment apps use it to skip digital items in mixed carts.
    public let collectShippingAddress: Bool
    /// When the product was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// Call-to-action button label shown on the product purchase page.
    public let customCta: Nullable<ProductCustomCta>
    /// URL the call-to-action button links to instead of checkout.
    public let customCtaUrl: Nullable<String>
    /// Custom text label on customer's bank statement.
    public let customStatementDescriptor: Nullable<String>
    /// Buyable variant to show and check out with. The configured default when that variant is buyable, otherwise the first buyable variant in product-page order. `null` when none is buyable.
    public let defaultVariant: Nullable<ProductPublicVariant>
    /// Written description displayed on the product page. `null` if none is set.
    public let description: Nullable<String>
    /// Dimensions of one item, excluding packaging, in the supplied unit. `null` if no dimensions are set.
    public let dimensions: Nullable<ProductDimensions>
    public let experiences: [ProductExperience]
    /// External identifier stored on the product for your own reference.
    public let externalIdentifier: Nullable<String>
    public let faq: [ProductFaq]
    public let galleryImages: [ProductGalleryImage]
    /// Commission rate affiliates earn through the global affiliate program.
    public let globalAffiliatePercentage: Nullable<Double>
    /// Enrollment status in the global affiliate program.
    public let globalAffiliateStatus: Nullable<ProductGlobalAffiliateStatus>
    /// Short marketing headline displayed on product page.
    public let headline: Nullable<String>
    /// Product ID, prefixed `prod_`.
    public let id: String
    /// Industry type the product belongs to, within its `business_type`. It comes from the product's category, and is the account's own industry type when the category allows it. `null` when neither is classified.
    public let industryType: Nullable<String>
    public let labels: [String]
    /// Logo image URL shown on product pages and in search results. `null` when the product has no logo.
    public let logoUrl: Nullable<String>
    /// Listing state on the whop.com marketplace. `pending_review` means submitted and awaiting review; `live_marketplace` means approved and discoverable.
    public let marketplaceStatus: ProductMarketplaceStatus
    /// Commission rate members earn through the member affiliate program.
    public let memberAffiliatePercentage: Nullable<Double>
    /// Enrollment status in the member affiliate program.
    public let memberAffiliateStatus: Nullable<ProductMemberAffiliateStatus>
    /// Active memberships for this product; 0 if public member counts are disabled.
    public let memberCount: Double
    /// Custom key-value pairs stored on the product.
    public let metadata: Nullable<[String: JSONValue]>
    /// User who owns the account selling this product.
    public let ownerUser: Nullable<[String: JSONValue]>
    /// Display settings of the product page.
    public let productPageConfig: ProductPageConfig
    /// Tax code for this product. Whop uses it only on direct sales when the account's `tax_remitted_by` is `self`. `null` when the product has no tax code.
    public let productTaxCode: Nullable<[String: JSONValue]>
    /// Published customer reviews for this product.
    public let publishedReviewsCount: Double
    /// URL slug for the product's public link.
    public let route: String
    /// Category of what the product sells. Whop uses it to choose the tax code of the product. On direct sales when the account's `tax_remitted_by` is `self`, a tax code on the product or the account takes priority. See [Tax Categories](/api-reference/products/tax-categories) for the meaning of each value. `null` when the product has no category.
    public let taxCategory: Nullable<ProductTaxCategory>
    /// Who set `tax_category`. `self` means that the account set it. The account can change it. `whop` means that Whop set it. An update that sends a different category returns a `409`. `null` when `tax_category` is `null`.
    public let taxCategorySetBy: Nullable<ProductTaxCategorySetBy>
    /// Product display name shown to customers.
    public let title: String
    /// Whether customers can transfer their memberships to another user. When `false`, buyers cannot create transfer links. Sellers can still transfer on their behalf.
    public let transferable: Bool
    /// When the product was last updated, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// The option set the product's variants span, as a map of attribute name to the values in use, e.g. `{"color": ["Blue", "Red"], "size": ["S", "M", "L"]}`. Derived from the visible, non-invoice variants that carry `attributes`: keys alphabetical, values in the order the variants were created. Read-only. `null` when the product has no variants.
    public let variantAttributes: Nullable<[String: JSONValue]>
    public let variants: Nullable<[VariantListItem]>
    /// Whether the product has been verified by Whop.
    public let verified: Bool
    /// Whether the product is publicly visible, hidden, or archived.
    public let visibility: Nullable<String>
    /// Weight of one item, excluding packaging, in the supplied unit. `null` if no weight is set.
    public let weight: Nullable<ProductWeight>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        account: Nullable<[String: JSONValue]>,
        averageReviewRating: Double,
        businessType: Nullable<String>,
        collectShippingAddress: Bool,
        createdAt: String,
        customCta: Nullable<ProductCustomCta>,
        customCtaUrl: Nullable<String>,
        customStatementDescriptor: Nullable<String>,
        defaultVariant: Nullable<ProductPublicVariant>,
        description: Nullable<String>,
        dimensions: Nullable<ProductDimensions>,
        experiences: [ProductExperience],
        externalIdentifier: Nullable<String>,
        faq: [ProductFaq],
        galleryImages: [ProductGalleryImage],
        globalAffiliatePercentage: Nullable<Double>,
        globalAffiliateStatus: Nullable<ProductGlobalAffiliateStatus>,
        headline: Nullable<String>,
        id: String,
        industryType: Nullable<String>,
        labels: [String],
        logoUrl: Nullable<String>,
        marketplaceStatus: ProductMarketplaceStatus,
        memberAffiliatePercentage: Nullable<Double>,
        memberAffiliateStatus: Nullable<ProductMemberAffiliateStatus>,
        memberCount: Double,
        metadata: Nullable<[String: JSONValue]>,
        ownerUser: Nullable<[String: JSONValue]>,
        productPageConfig: ProductPageConfig,
        productTaxCode: Nullable<[String: JSONValue]>,
        publishedReviewsCount: Double,
        route: String,
        taxCategory: Nullable<ProductTaxCategory>,
        taxCategorySetBy: Nullable<ProductTaxCategorySetBy>,
        title: String,
        transferable: Bool,
        updatedAt: String,
        variantAttributes: Nullable<[String: JSONValue]>,
        variants: Nullable<[VariantListItem]>,
        verified: Bool,
        visibility: Nullable<String>,
        weight: Nullable<ProductWeight>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.account = account
        self.averageReviewRating = averageReviewRating
        self.businessType = businessType
        self.collectShippingAddress = collectShippingAddress
        self.createdAt = createdAt
        self.customCta = customCta
        self.customCtaUrl = customCtaUrl
        self.customStatementDescriptor = customStatementDescriptor
        self.defaultVariant = defaultVariant
        self.description = description
        self.dimensions = dimensions
        self.experiences = experiences
        self.externalIdentifier = externalIdentifier
        self.faq = faq
        self.galleryImages = galleryImages
        self.globalAffiliatePercentage = globalAffiliatePercentage
        self.globalAffiliateStatus = globalAffiliateStatus
        self.headline = headline
        self.id = id
        self.industryType = industryType
        self.labels = labels
        self.logoUrl = logoUrl
        self.marketplaceStatus = marketplaceStatus
        self.memberAffiliatePercentage = memberAffiliatePercentage
        self.memberAffiliateStatus = memberAffiliateStatus
        self.memberCount = memberCount
        self.metadata = metadata
        self.ownerUser = ownerUser
        self.productPageConfig = productPageConfig
        self.productTaxCode = productTaxCode
        self.publishedReviewsCount = publishedReviewsCount
        self.route = route
        self.taxCategory = taxCategory
        self.taxCategorySetBy = taxCategorySetBy
        self.title = title
        self.transferable = transferable
        self.updatedAt = updatedAt
        self.variantAttributes = variantAttributes
        self.variants = variants
        self.verified = verified
        self.visibility = visibility
        self.weight = weight
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.account = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .account)
        self.averageReviewRating = try container.decode(Double.self, forKey: .averageReviewRating)
        self.businessType = try container.decode(Nullable<String>.self, forKey: .businessType)
        self.collectShippingAddress = try container.decode(Bool.self, forKey: .collectShippingAddress)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.customCta = try container.decode(Nullable<ProductCustomCta>.self, forKey: .customCta)
        self.customCtaUrl = try container.decode(Nullable<String>.self, forKey: .customCtaUrl)
        self.customStatementDescriptor = try container.decode(Nullable<String>.self, forKey: .customStatementDescriptor)
        self.defaultVariant = try container.decode(Nullable<ProductPublicVariant>.self, forKey: .defaultVariant)
        self.description = try container.decode(Nullable<String>.self, forKey: .description)
        self.dimensions = try container.decode(Nullable<ProductDimensions>.self, forKey: .dimensions)
        self.experiences = try container.decode([ProductExperience].self, forKey: .experiences)
        self.externalIdentifier = try container.decode(Nullable<String>.self, forKey: .externalIdentifier)
        self.faq = try container.decode([ProductFaq].self, forKey: .faq)
        self.galleryImages = try container.decode([ProductGalleryImage].self, forKey: .galleryImages)
        self.globalAffiliatePercentage = try container.decode(Nullable<Double>.self, forKey: .globalAffiliatePercentage)
        self.globalAffiliateStatus = try container.decode(Nullable<ProductGlobalAffiliateStatus>.self, forKey: .globalAffiliateStatus)
        self.headline = try container.decode(Nullable<String>.self, forKey: .headline)
        self.id = try container.decode(String.self, forKey: .id)
        self.industryType = try container.decode(Nullable<String>.self, forKey: .industryType)
        self.labels = try container.decode([String].self, forKey: .labels)
        self.logoUrl = try container.decode(Nullable<String>.self, forKey: .logoUrl)
        self.marketplaceStatus = try container.decode(ProductMarketplaceStatus.self, forKey: .marketplaceStatus)
        self.memberAffiliatePercentage = try container.decode(Nullable<Double>.self, forKey: .memberAffiliatePercentage)
        self.memberAffiliateStatus = try container.decode(Nullable<ProductMemberAffiliateStatus>.self, forKey: .memberAffiliateStatus)
        self.memberCount = try container.decode(Double.self, forKey: .memberCount)
        self.metadata = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .metadata)
        self.ownerUser = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .ownerUser)
        self.productPageConfig = try container.decode(ProductPageConfig.self, forKey: .productPageConfig)
        self.productTaxCode = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .productTaxCode)
        self.publishedReviewsCount = try container.decode(Double.self, forKey: .publishedReviewsCount)
        self.route = try container.decode(String.self, forKey: .route)
        self.taxCategory = try container.decode(Nullable<ProductTaxCategory>.self, forKey: .taxCategory)
        self.taxCategorySetBy = try container.decode(Nullable<ProductTaxCategorySetBy>.self, forKey: .taxCategorySetBy)
        self.title = try container.decode(String.self, forKey: .title)
        self.transferable = try container.decode(Bool.self, forKey: .transferable)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.variantAttributes = try container.decode(Nullable<[String: JSONValue]>.self, forKey: .variantAttributes)
        self.variants = try container.decode(Nullable<[VariantListItem]>.self, forKey: .variants)
        self.verified = try container.decode(Bool.self, forKey: .verified)
        self.visibility = try container.decode(Nullable<String>.self, forKey: .visibility)
        self.weight = try container.decode(Nullable<ProductWeight>.self, forKey: .weight)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.account, forKey: .account)
        try container.encode(self.averageReviewRating, forKey: .averageReviewRating)
        try container.encode(self.businessType, forKey: .businessType)
        try container.encode(self.collectShippingAddress, forKey: .collectShippingAddress)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.customCta, forKey: .customCta)
        try container.encode(self.customCtaUrl, forKey: .customCtaUrl)
        try container.encode(self.customStatementDescriptor, forKey: .customStatementDescriptor)
        try container.encode(self.defaultVariant, forKey: .defaultVariant)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.dimensions, forKey: .dimensions)
        try container.encode(self.experiences, forKey: .experiences)
        try container.encode(self.externalIdentifier, forKey: .externalIdentifier)
        try container.encode(self.faq, forKey: .faq)
        try container.encode(self.galleryImages, forKey: .galleryImages)
        try container.encode(self.globalAffiliatePercentage, forKey: .globalAffiliatePercentage)
        try container.encode(self.globalAffiliateStatus, forKey: .globalAffiliateStatus)
        try container.encode(self.headline, forKey: .headline)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.industryType, forKey: .industryType)
        try container.encode(self.labels, forKey: .labels)
        try container.encode(self.logoUrl, forKey: .logoUrl)
        try container.encode(self.marketplaceStatus, forKey: .marketplaceStatus)
        try container.encode(self.memberAffiliatePercentage, forKey: .memberAffiliatePercentage)
        try container.encode(self.memberAffiliateStatus, forKey: .memberAffiliateStatus)
        try container.encode(self.memberCount, forKey: .memberCount)
        try container.encode(self.metadata, forKey: .metadata)
        try container.encode(self.ownerUser, forKey: .ownerUser)
        try container.encode(self.productPageConfig, forKey: .productPageConfig)
        try container.encode(self.productTaxCode, forKey: .productTaxCode)
        try container.encode(self.publishedReviewsCount, forKey: .publishedReviewsCount)
        try container.encode(self.route, forKey: .route)
        try container.encode(self.taxCategory, forKey: .taxCategory)
        try container.encode(self.taxCategorySetBy, forKey: .taxCategorySetBy)
        try container.encode(self.title, forKey: .title)
        try container.encode(self.transferable, forKey: .transferable)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.variantAttributes, forKey: .variantAttributes)
        try container.encode(self.variants, forKey: .variants)
        try container.encode(self.verified, forKey: .verified)
        try container.encode(self.visibility, forKey: .visibility)
        try container.encode(self.weight, forKey: .weight)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case account
        case averageReviewRating = "average_review_rating"
        case businessType = "business_type"
        case collectShippingAddress = "collect_shipping_address"
        case createdAt = "created_at"
        case customCta = "custom_cta"
        case customCtaUrl = "custom_cta_url"
        case customStatementDescriptor = "custom_statement_descriptor"
        case defaultVariant = "default_variant"
        case description
        case dimensions
        case experiences
        case externalIdentifier = "external_identifier"
        case faq
        case galleryImages = "gallery_images"
        case globalAffiliatePercentage = "global_affiliate_percentage"
        case globalAffiliateStatus = "global_affiliate_status"
        case headline
        case id
        case industryType = "industry_type"
        case labels
        case logoUrl = "logo_url"
        case marketplaceStatus = "marketplace_status"
        case memberAffiliatePercentage = "member_affiliate_percentage"
        case memberAffiliateStatus = "member_affiliate_status"
        case memberCount = "member_count"
        case metadata
        case ownerUser = "owner_user"
        case productPageConfig = "product_page_config"
        case productTaxCode = "product_tax_code"
        case publishedReviewsCount = "published_reviews_count"
        case route
        case taxCategory = "tax_category"
        case taxCategorySetBy = "tax_category_set_by"
        case title
        case transferable
        case updatedAt = "updated_at"
        case variantAttributes = "variant_attributes"
        case variants
        case verified
        case visibility
        case weight
    }
}