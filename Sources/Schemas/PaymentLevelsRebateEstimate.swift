import Foundation

public struct PaymentLevelsRebateEstimate: Codable, Hashable, Sendable {
    /// Estimated part of the account's monthly rebate for this payment, in the currency it settled in. `0` when the account's spend so far doesn't cover it, or its fee is already at or below the level's rate.
    public let amount: Money
    /// How much of the payment the account's spend so far covers, from `0` to `1`. The month's earliest card payments are covered first.
    public let coveredShare: Double
    /// Processing fee as a percentage of the amount it was charged on, before the rebate, where `2.7` means 2.7%.
    public let effectiveRatePercentage: Nullable<Double>
    /// The account's level so far this month, from `0` up to `10`. The month closes at the highest level the account reaches.
    public let level: Int
    /// Card processing percentage at `level` for cards from `region`, where `2.1` means 2.1%. `null` when the fee matched no level rate.
    public let processingRatePercentage: Nullable<Double>
    /// Card region the processing fee was charged in, which sets `processing_rate_percentage`. `null` when the fee matched no level rate.
    public let region: Nullable<PaymentLevelsRebateEstimateRegion>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        amount: Money,
        coveredShare: Double,
        effectiveRatePercentage: Nullable<Double>,
        level: Int,
        processingRatePercentage: Nullable<Double>,
        region: Nullable<PaymentLevelsRebateEstimateRegion>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.amount = amount
        self.coveredShare = coveredShare
        self.effectiveRatePercentage = effectiveRatePercentage
        self.level = level
        self.processingRatePercentage = processingRatePercentage
        self.region = region
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.decode(Money.self, forKey: .amount)
        self.coveredShare = try container.decode(Double.self, forKey: .coveredShare)
        self.effectiveRatePercentage = try container.decode(Nullable<Double>.self, forKey: .effectiveRatePercentage)
        self.level = try container.decode(Int.self, forKey: .level)
        self.processingRatePercentage = try container.decode(Nullable<Double>.self, forKey: .processingRatePercentage)
        self.region = try container.decode(Nullable<PaymentLevelsRebateEstimateRegion>.self, forKey: .region)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.amount, forKey: .amount)
        try container.encode(self.coveredShare, forKey: .coveredShare)
        try container.encode(self.effectiveRatePercentage, forKey: .effectiveRatePercentage)
        try container.encode(self.level, forKey: .level)
        try container.encode(self.processingRatePercentage, forKey: .processingRatePercentage)
        try container.encode(self.region, forKey: .region)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case amount
        case coveredShare = "covered_share"
        case effectiveRatePercentage = "effective_rate_percentage"
        case level
        case processingRatePercentage = "processing_rate_percentage"
        case region
    }
}