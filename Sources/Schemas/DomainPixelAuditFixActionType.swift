import Foundation

/// The change. `pause_ad_group`: pause the ad group in `ids`. `set_daily_budget`: set the daily budget of the campaign or ad group in `ids` to `budget`. `relaunch_with_conversion_event`: a launched ad group can't change its event. Duplicate each campaign in `ids`, then set `new_conversion_event` on each copied ad group that optimizes for `old_conversion_event`.
public enum DomainPixelAuditFixActionType: String, Codable, Hashable, CaseIterable, Sendable {
    case pauseAdGroup = "pause_ad_group"
    case setDailyBudget = "set_daily_budget"
    case relaunchWithConversionEvent = "relaunch_with_conversion_event"
}