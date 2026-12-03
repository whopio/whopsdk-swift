import Foundation

/// One column of a stats row. A property is an object with its `id` and `name`. A `currency` metric is a Money object. Other metrics are numbers. `null` when a metric has no value for the row.
public enum StatsReportValue: Codable, Hashable, Sendable {
    case statsPropertyValue(StatsPropertyValue)
    case money(Money)
    case double(Double)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(StatsPropertyValue.self) {
            self = .statsPropertyValue(value)
        } else if let value = try? container.decode(Money.self) {
            self = .money(value)
        } else if let value = try? container.decode(Double.self) {
            self = .double(value)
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
        case .statsPropertyValue(let value):
            try container.encode(value)
        case .money(let value):
            try container.encode(value)
        case .double(let value):
            try container.encode(value)
        }
    }
}