import Foundation

/// Width of the receipt paper. `null` when each register uses the width of its own printer.
public enum PosReceiptPreferencesPaperWidth: String, Codable, Hashable, CaseIterable, Sendable {
    case mm58
    case mm80
}