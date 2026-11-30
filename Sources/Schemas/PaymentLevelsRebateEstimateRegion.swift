import Foundation

/// Card region the processing fee was charged in, which sets `processing_rate_percentage`. `null` when the fee matched no level rate.
public enum PaymentLevelsRebateEstimateRegion: String, Codable, Hashable, CaseIterable, Sendable {
    case usAndCanada = "us_and_canada"
    case europeUkAndAustralia = "europe_uk_and_australia"
    case latinAmerica = "latin_america"
    case peru
    case brazil
}