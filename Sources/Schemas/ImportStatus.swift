import Foundation

/// `previewing` reads the source. `ready` has a preview and waits for you to start it. `running` writes the data. `awaiting_transfer` is a Stripe import that wrote everything it could and waits for Stripe to send the saved cards, which subscriptions and payment methods need. `completed` and `failed` are final.
public enum ImportStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case previewing
    case ready
    case running
    case awaitingTransfer = "awaiting_transfer"
    case completed
    case failed
}