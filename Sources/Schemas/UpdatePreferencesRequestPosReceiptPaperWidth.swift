import Foundation

/// Width of the receipt paper. Pass `null` to use the width of each register's printer.
public enum UpdatePreferencesRequestPosReceiptPaperWidth: String, Codable, Hashable, CaseIterable, Sendable {
    case mm58
    case mm80
}