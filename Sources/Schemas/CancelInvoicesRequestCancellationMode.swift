import Foundation

/// How to cancel the invoice: `void`, `uncollectible`, or `close`.
public enum CancelInvoicesRequestCancellationMode: String, Codable, Hashable, CaseIterable, Sendable {
    case void
    case uncollectible
    case close
}