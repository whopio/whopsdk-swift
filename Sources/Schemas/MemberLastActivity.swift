import Foundation

/// What happened at the member's `last_activity_at`. `type` says which kind it is.
public enum MemberLastActivity: Codable, Hashable, Sendable {
    case event(MemberLastActivityEvent)
    case message(MemberLastActivityMessage)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .type)
        switch discriminant {
        case "event":
            self = .event(try MemberLastActivityEvent(from: decoder))
        case "message":
            self = .message(try MemberLastActivityMessage(from: decoder))
        default:
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown shape discriminant value: \(discriminant)"
                )
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case .event(let data):
            try container.encode("event", forKey: .type)
            try data.encode(to: encoder)
        case .message(let data):
            try container.encode("message", forKey: .type)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case type
    }
}