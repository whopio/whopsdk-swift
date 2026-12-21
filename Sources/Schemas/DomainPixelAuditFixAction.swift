import Foundation

public struct DomainPixelAuditFixAction: Codable, Hashable, Sendable {
    /// The new daily budget, with `set_daily_budget`. `null` for any other change.
    public let budget: Nullable<Money>
    public let ids: [String]
    /// The conversion event the copies optimize for, with `relaunch_with_conversion_event`. `null` for any other change.
    public let newConversionEvent: Nullable<String>
    /// The conversion event the affected ad groups optimize for now, with `relaunch_with_conversion_event`. Only copied ad groups on it switch. `null` for any other change.
    public let oldConversionEvent: Nullable<String>
    /// The change. `pause_ad_group`: pause the ad group in `ids`. `set_daily_budget`: set the daily budget of the campaign or ad group in `ids` to `budget`. `relaunch_with_conversion_event`: a launched ad group can't change its event. Duplicate each campaign in `ids`, then set `new_conversion_event` on each copied ad group that optimizes for `old_conversion_event`.
    public let type: DomainPixelAuditFixActionType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        budget: Nullable<Money>,
        ids: [String],
        newConversionEvent: Nullable<String>,
        oldConversionEvent: Nullable<String>,
        type: DomainPixelAuditFixActionType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.budget = budget
        self.ids = ids
        self.newConversionEvent = newConversionEvent
        self.oldConversionEvent = oldConversionEvent
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.budget = try container.decode(Nullable<Money>.self, forKey: .budget)
        self.ids = try container.decode([String].self, forKey: .ids)
        self.newConversionEvent = try container.decode(Nullable<String>.self, forKey: .newConversionEvent)
        self.oldConversionEvent = try container.decode(Nullable<String>.self, forKey: .oldConversionEvent)
        self.type = try container.decode(DomainPixelAuditFixActionType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.budget, forKey: .budget)
        try container.encode(self.ids, forKey: .ids)
        try container.encode(self.newConversionEvent, forKey: .newConversionEvent)
        try container.encode(self.oldConversionEvent, forKey: .oldConversionEvent)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case budget
        case ids
        case newConversionEvent = "new_conversion_event"
        case oldConversionEvent = "old_conversion_event"
        case type
    }
}