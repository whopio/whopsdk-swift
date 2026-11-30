import Foundation

/// How to send the draft. `invoice` issues it and emails it to be paid. `quote` emails it as a quote and keeps it a draft. Defaults to `invoice`.
public enum SendInvoicesRequestSendAs: String, Codable, Hashable, CaseIterable, Sendable {
    case invoice
    case quote
}