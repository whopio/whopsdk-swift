import Foundation

/// Total in USD for this ad so far this hour, to the cent, including your margin. Required while the campaign is still running. For a 5% margin on a 100.00 daily budget, spend 95.00 on ads and report 100.00 across the day. After the campaign is completed, leave it out to keep the spend already recorded, or send that same spend. A higher spend is refused.
public enum ReportStatsAdsRequestSpend: Codable, Hashable, Sendable {
    case double(Double)
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Double.self) {
            self = .double(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .double(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        }
    }
}