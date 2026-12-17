import Foundation

public struct PaymentRiskAnalysis: Codable, Hashable, Sendable {
    /// Share of this buyer's charge attempts at this account that succeeded, from 0 to 100. An attempt is a payment at this account whose status is succeeded or failed. Null when this buyer has no such attempt here. Payments at other accounts are not included.
    public let authorizationRate: Nullable<Double>
    /// True when the billing address country and the checkout IP country are the same. Null when either country is unknown.
    public let billingCountryMatchesIp: Nullable<Bool>
    /// IP address Whop captured from the buyer's browser at checkout. Null when the buyer was not present, or when the merchant's server supplied the address.
    public let ipAddress: Nullable<String>
    /// City derived from the checkout IP. Null when it was not resolved.
    public let ipCity: Nullable<String>
    /// Country derived from the checkout IP, as an ISO 3166-1 alpha-2 code. Null when it was not resolved.
    public let ipCountry: Nullable<String>
    /// Latitude of the checkout IP. Taken from the edge capture when it has one, otherwise from the local IP geolocation file for this browser IP. Null when neither has coordinates.
    public let ipLatitude: Nullable<Double>
    /// Longitude of the checkout IP. Taken from the edge capture when it has one, otherwise from the local IP geolocation file for this browser IP. Null when neither has coordinates.
    public let ipLongitude: Nullable<Double>
    /// Region or state derived from the checkout IP. Null when it was not resolved.
    public let ipRegion: Nullable<String>
    /// How closely this buyer's name matches the local part of their email, from 0 to 1. 1 means the letters and digits are the same string, using edit distance. Computed only from this payment. Null when the payment has no name or no email.
    public let nameEmailSimilarity: Nullable<Double>
    /// How many other buyers at this account paid with the same card as this payment. Capped at 100, which means 100 or more. Buyers at other accounts are not included.
    public let relatedCustomersCount: Nullable<Int>
    /// How many other payments at this account share this customer account or card. Capped at 100, which means 100 or more. Payments at other accounts are not included.
    public let relatedPaymentsCount: Nullable<Int>
    /// True when the shipping address country and the checkout IP country are the same. Null when the payment has no shipping address, or when either country is unknown.
    public let shippingCountryMatchesIp: Nullable<Bool>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        authorizationRate: Nullable<Double>,
        billingCountryMatchesIp: Nullable<Bool>,
        ipAddress: Nullable<String>,
        ipCity: Nullable<String>,
        ipCountry: Nullable<String>,
        ipLatitude: Nullable<Double>,
        ipLongitude: Nullable<Double>,
        ipRegion: Nullable<String>,
        nameEmailSimilarity: Nullable<Double>,
        relatedCustomersCount: Nullable<Int>,
        relatedPaymentsCount: Nullable<Int>,
        shippingCountryMatchesIp: Nullable<Bool>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.authorizationRate = authorizationRate
        self.billingCountryMatchesIp = billingCountryMatchesIp
        self.ipAddress = ipAddress
        self.ipCity = ipCity
        self.ipCountry = ipCountry
        self.ipLatitude = ipLatitude
        self.ipLongitude = ipLongitude
        self.ipRegion = ipRegion
        self.nameEmailSimilarity = nameEmailSimilarity
        self.relatedCustomersCount = relatedCustomersCount
        self.relatedPaymentsCount = relatedPaymentsCount
        self.shippingCountryMatchesIp = shippingCountryMatchesIp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.authorizationRate = try container.decode(Nullable<Double>.self, forKey: .authorizationRate)
        self.billingCountryMatchesIp = try container.decode(Nullable<Bool>.self, forKey: .billingCountryMatchesIp)
        self.ipAddress = try container.decode(Nullable<String>.self, forKey: .ipAddress)
        self.ipCity = try container.decode(Nullable<String>.self, forKey: .ipCity)
        self.ipCountry = try container.decode(Nullable<String>.self, forKey: .ipCountry)
        self.ipLatitude = try container.decode(Nullable<Double>.self, forKey: .ipLatitude)
        self.ipLongitude = try container.decode(Nullable<Double>.self, forKey: .ipLongitude)
        self.ipRegion = try container.decode(Nullable<String>.self, forKey: .ipRegion)
        self.nameEmailSimilarity = try container.decode(Nullable<Double>.self, forKey: .nameEmailSimilarity)
        self.relatedCustomersCount = try container.decode(Nullable<Int>.self, forKey: .relatedCustomersCount)
        self.relatedPaymentsCount = try container.decode(Nullable<Int>.self, forKey: .relatedPaymentsCount)
        self.shippingCountryMatchesIp = try container.decode(Nullable<Bool>.self, forKey: .shippingCountryMatchesIp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.authorizationRate, forKey: .authorizationRate)
        try container.encode(self.billingCountryMatchesIp, forKey: .billingCountryMatchesIp)
        try container.encode(self.ipAddress, forKey: .ipAddress)
        try container.encode(self.ipCity, forKey: .ipCity)
        try container.encode(self.ipCountry, forKey: .ipCountry)
        try container.encode(self.ipLatitude, forKey: .ipLatitude)
        try container.encode(self.ipLongitude, forKey: .ipLongitude)
        try container.encode(self.ipRegion, forKey: .ipRegion)
        try container.encode(self.nameEmailSimilarity, forKey: .nameEmailSimilarity)
        try container.encode(self.relatedCustomersCount, forKey: .relatedCustomersCount)
        try container.encode(self.relatedPaymentsCount, forKey: .relatedPaymentsCount)
        try container.encode(self.shippingCountryMatchesIp, forKey: .shippingCountryMatchesIp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case authorizationRate = "authorization_rate"
        case billingCountryMatchesIp = "billing_country_matches_ip"
        case ipAddress = "ip_address"
        case ipCity = "ip_city"
        case ipCountry = "ip_country"
        case ipLatitude = "ip_latitude"
        case ipLongitude = "ip_longitude"
        case ipRegion = "ip_region"
        case nameEmailSimilarity = "name_email_similarity"
        case relatedCustomersCount = "related_customers_count"
        case relatedPaymentsCount = "related_payments_count"
        case shippingCountryMatchesIp = "shipping_country_matches_ip"
    }
}