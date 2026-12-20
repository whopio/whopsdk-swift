import Foundation

extension Requests {
    public struct UpdateProductsRequest: Codable, Hashable, Sendable {
        /// A wide image for the product, shown on the product page and on listing cards. Pass `{ id }` for an existing attachment or `{ direct_upload_id }` for a completed direct upload; `null` removes it.
        public let bannerImage: Nullable<UpdateProductsRequestBannerImage>?
        /// A written description displayed on the product page. Maximum 1,500 characters.
        public let description: Nullable<String>?
        /// Dimensions of one item, excluding packaging. Replaces all dimensions. Send `null` to clear them.
        public let dimensions: Nullable<UpdateProductsRequestDimensions>?
        /// Images or videos displayed in the product gallery, in display order. Replaces the existing gallery. Send an empty array to clear it; omit or pass null to leave it unchanged. A banner image does not populate the gallery.
        public let galleryImages: Nullable<[UpdateProductsRequestGalleryImagesItem]>?
        /// A short marketing headline for the product page. Maximum 80 characters.
        public let headline: Nullable<String>?
        /// Labels used to group products into collections. Replaces the existing labels. Send an empty array to clear them.
        public let labels: Nullable<[String]>?
        /// Custom key-value pairs to store on the product.
        public let metadata: Nullable<[String: JSONValue]>?
        /// Tax code ID, prefixed `ptc_`, or a tax code such as `SOFTWARE_B2B`. Whop uses it only on direct sales when the account's `tax_remitted_by` is `self`. Send `null` to remove the code. See [Product Tax Codes](/api-reference/products/tax-codes).
        public let productTaxCodeId: Nullable<String>?
        /// Deprecated: use `/api/v1/automations` to welcome new members. Whether to send an automated welcome message in a support chat when a user joins this product.
        public let sendWelcomeMessage: Nullable<Bool>?
        /// Category of what the product sells. Whop uses it to choose the tax code of the product. On direct sales when the account's `tax_remitted_by` is `self`, a tax code on the product or the account takes priority. See [Tax Categories](/api-reference/products/tax-categories) for the meaning of each value. You cannot remove a category after you set it. A `null` value returns a `400`. If Whop set the category, an update that sends a different category returns a `409` with the code `tax_category_set_by_whop`.
        public let taxCategory: UpdateProductsRequestTaxCategory?
        /// The display name of the product. Maximum 80 characters.
        public let title: String?
        /// Whether customers can transfer their memberships to another user from their billing portal. Defaults to `true`. When `false`, buyers cannot create transfer links. You can still transfer memberships on their behalf.
        public let transferable: Bool?
        /// Whether the product is visible to customers.
        public let visibility: String?
        /// Weight of one item, excluding packaging. Replaces the whole weight. Send `null` to clear it.
        public let weight: Nullable<UpdateProductsRequestWeight>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            bannerImage: Nullable<UpdateProductsRequestBannerImage>? = nil,
            description: Nullable<String>? = nil,
            dimensions: Nullable<UpdateProductsRequestDimensions>? = nil,
            galleryImages: Nullable<[UpdateProductsRequestGalleryImagesItem]>? = nil,
            headline: Nullable<String>? = nil,
            labels: Nullable<[String]>? = nil,
            metadata: Nullable<[String: JSONValue]>? = nil,
            productTaxCodeId: Nullable<String>? = nil,
            sendWelcomeMessage: Nullable<Bool>? = nil,
            taxCategory: UpdateProductsRequestTaxCategory? = nil,
            title: String? = nil,
            transferable: Bool? = nil,
            visibility: String? = nil,
            weight: Nullable<UpdateProductsRequestWeight>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.bannerImage = bannerImage
            self.description = description
            self.dimensions = dimensions
            self.galleryImages = galleryImages
            self.headline = headline
            self.labels = labels
            self.metadata = metadata
            self.productTaxCodeId = productTaxCodeId
            self.sendWelcomeMessage = sendWelcomeMessage
            self.taxCategory = taxCategory
            self.title = title
            self.transferable = transferable
            self.visibility = visibility
            self.weight = weight
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.bannerImage = try container.decodeNullableIfPresent(UpdateProductsRequestBannerImage.self, forKey: .bannerImage)
            self.description = try container.decodeNullableIfPresent(String.self, forKey: .description)
            self.dimensions = try container.decodeNullableIfPresent(UpdateProductsRequestDimensions.self, forKey: .dimensions)
            self.galleryImages = try container.decodeNullableIfPresent([UpdateProductsRequestGalleryImagesItem].self, forKey: .galleryImages)
            self.headline = try container.decodeNullableIfPresent(String.self, forKey: .headline)
            self.labels = try container.decodeNullableIfPresent([String].self, forKey: .labels)
            self.metadata = try container.decodeNullableIfPresent([String: JSONValue].self, forKey: .metadata)
            self.productTaxCodeId = try container.decodeNullableIfPresent(String.self, forKey: .productTaxCodeId)
            self.sendWelcomeMessage = try container.decodeNullableIfPresent(Bool.self, forKey: .sendWelcomeMessage)
            self.taxCategory = try container.decodeIfPresent(UpdateProductsRequestTaxCategory.self, forKey: .taxCategory)
            self.title = try container.decodeIfPresent(String.self, forKey: .title)
            self.transferable = try container.decodeIfPresent(Bool.self, forKey: .transferable)
            self.visibility = try container.decodeIfPresent(String.self, forKey: .visibility)
            self.weight = try container.decodeNullableIfPresent(UpdateProductsRequestWeight.self, forKey: .weight)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeNullableIfPresent(self.bannerImage, forKey: .bannerImage)
            try container.encodeNullableIfPresent(self.description, forKey: .description)
            try container.encodeNullableIfPresent(self.dimensions, forKey: .dimensions)
            try container.encodeNullableIfPresent(self.galleryImages, forKey: .galleryImages)
            try container.encodeNullableIfPresent(self.headline, forKey: .headline)
            try container.encodeNullableIfPresent(self.labels, forKey: .labels)
            try container.encodeNullableIfPresent(self.metadata, forKey: .metadata)
            try container.encodeNullableIfPresent(self.productTaxCodeId, forKey: .productTaxCodeId)
            try container.encodeNullableIfPresent(self.sendWelcomeMessage, forKey: .sendWelcomeMessage)
            try container.encodeIfPresent(self.taxCategory, forKey: .taxCategory)
            try container.encodeIfPresent(self.title, forKey: .title)
            try container.encodeIfPresent(self.transferable, forKey: .transferable)
            try container.encodeIfPresent(self.visibility, forKey: .visibility)
            try container.encodeNullableIfPresent(self.weight, forKey: .weight)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case bannerImage = "banner_image"
            case description
            case dimensions
            case galleryImages = "gallery_images"
            case headline
            case labels
            case metadata
            case productTaxCodeId = "product_tax_code_id"
            case sendWelcomeMessage = "send_welcome_message"
            case taxCategory = "tax_category"
            case title
            case transferable
            case visibility
            case weight
        }
    }
}