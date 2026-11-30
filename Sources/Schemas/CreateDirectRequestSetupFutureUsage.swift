import Foundation

/// Attests that the buyer was told the card will be saved for later charges. `off_session` for merchant-initiated charges, `on_session` for buyer-present ones.
public enum CreateDirectRequestSetupFutureUsage: String, Codable, Hashable, CaseIterable, Sendable {
    case offSession = "off_session"
    case onSession = "on_session"
}