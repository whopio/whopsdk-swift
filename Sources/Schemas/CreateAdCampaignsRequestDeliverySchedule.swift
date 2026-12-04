import Foundation

/// Hours the campaign runs in each week, keyed by day, in the account's scheduling time zone. Each window runs from `start` to `end` on the hour, with `24:00` for midnight. A day's windows can't overlap or touch. A day that's empty or left out doesn't run. The schedule is replaced as a whole. `null` runs at every hour. Only for campaigns that own the budget. Setting one removes the schedules its ad groups set for themselves.
public struct CreateAdCampaignsRequestDeliverySchedule: Codable, Hashable, Sendable {
    /// Windows the campaign runs in on Friday.
    public let friday: [CreateAdCampaignsRequestDeliveryScheduleFridayItem]?
    /// Windows the campaign runs in on Monday.
    public let monday: [CreateAdCampaignsRequestDeliveryScheduleMondayItem]?
    /// Windows the campaign runs in on Saturday.
    public let saturday: [CreateAdCampaignsRequestDeliveryScheduleSaturdayItem]?
    /// Windows the campaign runs in on Sunday.
    public let sunday: [CreateAdCampaignsRequestDeliveryScheduleSundayItem]?
    /// Windows the campaign runs in on Thursday.
    public let thursday: [CreateAdCampaignsRequestDeliveryScheduleThursdayItem]?
    /// Windows the campaign runs in on Tuesday.
    public let tuesday: [CreateAdCampaignsRequestDeliveryScheduleTuesdayItem]?
    /// Windows the campaign runs in on Wednesday.
    public let wednesday: [CreateAdCampaignsRequestDeliveryScheduleWednesdayItem]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        friday: [CreateAdCampaignsRequestDeliveryScheduleFridayItem]? = nil,
        monday: [CreateAdCampaignsRequestDeliveryScheduleMondayItem]? = nil,
        saturday: [CreateAdCampaignsRequestDeliveryScheduleSaturdayItem]? = nil,
        sunday: [CreateAdCampaignsRequestDeliveryScheduleSundayItem]? = nil,
        thursday: [CreateAdCampaignsRequestDeliveryScheduleThursdayItem]? = nil,
        tuesday: [CreateAdCampaignsRequestDeliveryScheduleTuesdayItem]? = nil,
        wednesday: [CreateAdCampaignsRequestDeliveryScheduleWednesdayItem]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.friday = friday
        self.monday = monday
        self.saturday = saturday
        self.sunday = sunday
        self.thursday = thursday
        self.tuesday = tuesday
        self.wednesday = wednesday
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.friday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleFridayItem].self, forKey: .friday)
        self.monday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleMondayItem].self, forKey: .monday)
        self.saturday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleSaturdayItem].self, forKey: .saturday)
        self.sunday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleSundayItem].self, forKey: .sunday)
        self.thursday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleThursdayItem].self, forKey: .thursday)
        self.tuesday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleTuesdayItem].self, forKey: .tuesday)
        self.wednesday = try container.decodeIfPresent([CreateAdCampaignsRequestDeliveryScheduleWednesdayItem].self, forKey: .wednesday)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.friday, forKey: .friday)
        try container.encodeIfPresent(self.monday, forKey: .monday)
        try container.encodeIfPresent(self.saturday, forKey: .saturday)
        try container.encodeIfPresent(self.sunday, forKey: .sunday)
        try container.encodeIfPresent(self.thursday, forKey: .thursday)
        try container.encodeIfPresent(self.tuesday, forKey: .tuesday)
        try container.encodeIfPresent(self.wednesday, forKey: .wednesday)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case friday
        case monday
        case saturday
        case sunday
        case thursday
        case tuesday
        case wednesday
    }
}