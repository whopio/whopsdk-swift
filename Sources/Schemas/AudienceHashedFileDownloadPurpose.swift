import Foundation

/// Intended use for this hashed customer list: `targeting`, `lookalike_seed`, or `exclusion`.
public enum AudienceHashedFileDownloadPurpose: String, Codable, Hashable, CaseIterable, Sendable {
    case targeting
    case lookalikeSeed = "lookalike_seed"
    case exclusion
}