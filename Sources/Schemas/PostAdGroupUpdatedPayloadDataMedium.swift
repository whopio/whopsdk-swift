import Foundation

/// The object that shows the ad group's ads. `null` outside a `physical` campaign.
public enum PostAdGroupUpdatedPayloadDataMedium: String, Codable, Hashable, CaseIterable, Sendable {
    case billboard
    case screen
    case poster
    case bus
    case truck
    case blimp
}