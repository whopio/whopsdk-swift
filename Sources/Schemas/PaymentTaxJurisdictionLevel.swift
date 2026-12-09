import Foundation

/// Level of the jurisdiction that charges the tax. `null` when the tax provider reports no level, or a level outside this list.
public enum PaymentTaxJurisdictionLevel: String, Codable, Hashable, CaseIterable, Sendable {
    case country
    case state
    case province
    case county
    case city
    case district
    case special
}