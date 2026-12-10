import Foundation

public enum CreateEventsRequestBody: Codable, Hashable, Sendable {
    case eventInput(EventInput)
    case createEventsRequestBodyEvents(CreateEventsRequestBodyEvents)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(EventInput.self) {
            self = .eventInput(value)
        } else if let value = try? container.decode(CreateEventsRequestBodyEvents.self) {
            self = .createEventsRequestBodyEvents(value)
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
        case .eventInput(let value):
            try container.encode(value)
        case .createEventsRequestBodyEvents(let value):
            try container.encode(value)
        }
    }
}