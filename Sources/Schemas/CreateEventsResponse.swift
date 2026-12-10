import Foundation

public enum CreateEventsResponse: Codable, Hashable, Sendable {
    case createEventsResponseId(CreateEventsResponseId)
    case createEventsResponseEvents(CreateEventsResponseEvents)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(CreateEventsResponseId.self) {
            self = .createEventsResponseId(value)
        } else if let value = try? container.decode(CreateEventsResponseEvents.self) {
            self = .createEventsResponseEvents(value)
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
        case .createEventsResponseId(let value):
            try container.encode(value)
        case .createEventsResponseEvents(let value):
            try container.encode(value)
        }
    }
}