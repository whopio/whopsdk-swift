import Foundation

/// The object that shows the ad group's ads. Required in a `physical` campaign.
public enum CreateAdGroupsRequestMedium: String, Codable, Hashable, CaseIterable, Sendable {
    case billboard
    case screen
    case poster
    case bus
    case truck
}