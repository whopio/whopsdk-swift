import Foundation

/// What the amount measures. Use `currency` for money.
public enum EventInputItemsItemValueKind: String, Codable, Hashable, CaseIterable, Sendable {
    case currency
    case time
    case distance
    case count
    case dataSize = "data_size"
    case mass
    case energy
    case volume
    case area
}