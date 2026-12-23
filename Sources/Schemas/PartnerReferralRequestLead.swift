import Foundation

public struct PartnerReferralRequestLead: Codable, Hashable, Sendable {
    /// The business type Whop classified the business into, the same value as the account's `business_type`, such as `education`. `null` until the business is classified.
    public let businessType: Nullable<String>
    /// The business's country as a two-letter ISO 3166-1 code, such as `us`.
    public let country: Nullable<String>
    /// The industry type Whop classified the business into, the same one the account's `industry_type` names. `null` until the business is classified, or when no industry type fits.
    public let industryType: Nullable<IndustryTypeReference>
    /// Newest message between the partner and the business owner since the partner received the lead. Present when `include_last_message` is `true`. `null` when neither has written since then, or when the caller cannot read the chat.
    public let lastMessage: Nullable<ChatMessage>?
    /// The platform the owner said they are moving from, such as `stripe`, or `none`. `null` when the form did not ask.
    public let migratingFrom: Nullable<String>
    /// The business owner. A partner messages them with this user's ID.
    public let owner: UserSummary
    /// The business owner's email address. `null` until the partner accepts the offer.
    public let ownerEmail: Nullable<String>
    /// The business owner's phone number in E.164 format, such as `+14155552671`. `null` until the partner accepts the offer, or when the owner gave none.
    public let ownerPhone: Nullable<String>
    /// The revenue range the owner picked at signup, such as `0-50k` or `50-250k`. `null` when they skipped it.
    public let revenueBand: Nullable<String>
    public let setupSteps: [PartnerReferralRequestLeadSetupStep]
    /// When the business was created, as an ISO 8601 timestamp.
    public let signedUpAt: String
    /// The business's website. When the owner typed none but signed up with a company email address, that address's domain, such as `acme.com`. `null` when it has neither.
    public let website: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        businessType: Nullable<String>,
        country: Nullable<String>,
        industryType: Nullable<IndustryTypeReference>,
        lastMessage: Nullable<ChatMessage>? = nil,
        migratingFrom: Nullable<String>,
        owner: UserSummary,
        ownerEmail: Nullable<String>,
        ownerPhone: Nullable<String>,
        revenueBand: Nullable<String>,
        setupSteps: [PartnerReferralRequestLeadSetupStep],
        signedUpAt: String,
        website: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.businessType = businessType
        self.country = country
        self.industryType = industryType
        self.lastMessage = lastMessage
        self.migratingFrom = migratingFrom
        self.owner = owner
        self.ownerEmail = ownerEmail
        self.ownerPhone = ownerPhone
        self.revenueBand = revenueBand
        self.setupSteps = setupSteps
        self.signedUpAt = signedUpAt
        self.website = website
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.businessType = try container.decode(Nullable<String>.self, forKey: .businessType)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.industryType = try container.decode(Nullable<IndustryTypeReference>.self, forKey: .industryType)
        self.lastMessage = try container.decodeNullableIfPresent(ChatMessage.self, forKey: .lastMessage)
        self.migratingFrom = try container.decode(Nullable<String>.self, forKey: .migratingFrom)
        self.owner = try container.decode(UserSummary.self, forKey: .owner)
        self.ownerEmail = try container.decode(Nullable<String>.self, forKey: .ownerEmail)
        self.ownerPhone = try container.decode(Nullable<String>.self, forKey: .ownerPhone)
        self.revenueBand = try container.decode(Nullable<String>.self, forKey: .revenueBand)
        self.setupSteps = try container.decode([PartnerReferralRequestLeadSetupStep].self, forKey: .setupSteps)
        self.signedUpAt = try container.decode(String.self, forKey: .signedUpAt)
        self.website = try container.decode(Nullable<String>.self, forKey: .website)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.businessType, forKey: .businessType)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.industryType, forKey: .industryType)
        try container.encodeNullableIfPresent(self.lastMessage, forKey: .lastMessage)
        try container.encode(self.migratingFrom, forKey: .migratingFrom)
        try container.encode(self.owner, forKey: .owner)
        try container.encode(self.ownerEmail, forKey: .ownerEmail)
        try container.encode(self.ownerPhone, forKey: .ownerPhone)
        try container.encode(self.revenueBand, forKey: .revenueBand)
        try container.encode(self.setupSteps, forKey: .setupSteps)
        try container.encode(self.signedUpAt, forKey: .signedUpAt)
        try container.encode(self.website, forKey: .website)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case businessType = "business_type"
        case country
        case industryType = "industry_type"
        case lastMessage = "last_message"
        case migratingFrom = "migrating_from"
        case owner
        case ownerEmail = "owner_email"
        case ownerPhone = "owner_phone"
        case revenueBand = "revenue_band"
        case setupSteps = "setup_steps"
        case signedUpAt = "signed_up_at"
        case website
    }
}