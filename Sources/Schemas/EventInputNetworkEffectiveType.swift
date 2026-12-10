import Foundation

/// The class of the connection, as the Network Information API reports it.
public enum EventInputNetworkEffectiveType: String, Codable, Hashable, CaseIterable, Sendable {
    case slow2G = "slow-2g"
    case twoG = "2g"
    case threeG = "3g"
    case fourG = "4g"
}