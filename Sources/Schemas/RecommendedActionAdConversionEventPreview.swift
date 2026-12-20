import Foundation

public struct RecommendedActionAdConversionEventPreview: Codable, Hashable, Sendable {
    /// The ad group the action changes, prefixed `adgrp_`.
    public let adGroupId: String
    public let conversionEvent: Nullable<ConversionEvent>
    public let funnel: [RecommendedActionAdConversionEventFunnelStep]
    /// The event the ad group optimizes for now, such as `purchase`.
    public let previousConversionEvent: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        adGroupId: String,
        conversionEvent: Nullable<ConversionEvent>,
        funnel: [RecommendedActionAdConversionEventFunnelStep],
        previousConversionEvent: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.adGroupId = adGroupId
        self.conversionEvent = conversionEvent
        self.funnel = funnel
        self.previousConversionEvent = previousConversionEvent
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.adGroupId = try container.decode(String.self, forKey: .adGroupId)
        self.conversionEvent = try container.decode(Nullable<ConversionEvent>.self, forKey: .conversionEvent)
        self.funnel = try container.decode([RecommendedActionAdConversionEventFunnelStep].self, forKey: .funnel)
        self.previousConversionEvent = try container.decode(String.self, forKey: .previousConversionEvent)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.adGroupId, forKey: .adGroupId)
        try container.encode(self.conversionEvent, forKey: .conversionEvent)
        try container.encode(self.funnel, forKey: .funnel)
        try container.encode(self.previousConversionEvent, forKey: .previousConversionEvent)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case adGroupId = "ad_group_id"
        case conversionEvent = "conversion_event"
        case funnel
        case previousConversionEvent = "previous_conversion_event"
    }
}