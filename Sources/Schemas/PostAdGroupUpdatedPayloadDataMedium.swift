import Foundation

/// The object that shows the ad group's ads. `null` outside a `physical` campaign.
public enum PostAdGroupUpdatedPayloadDataMedium: String, Codable, Hashable, CaseIterable, Sendable {
    case blimp
    case billboard
}