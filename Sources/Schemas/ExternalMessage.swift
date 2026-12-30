import Foundation

/// The message outside chat that this message was sent or received as. `object` says which kind it is.
public enum ExternalMessage: Codable, Hashable, Sendable {
    case emailMessage(ExternalMessageEmail)
    case handwrittenCard(ExternalMessageHandwrittenCard)

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminant = try container.decode(String.self, forKey: .object)
        switch discriminant {
        case "email_message":
            self = .emailMessage(try ExternalMessageEmail(from: decoder))
        case "handwritten_card":
            self = .handwrittenCard(try ExternalMessageHandwrittenCard(from: decoder))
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
        case .emailMessage(let data):
            try container.encode("email_message", forKey: .object)
            try data.encode(to: encoder)
        case .handwrittenCard(let data):
            try container.encode("handwritten_card", forKey: .object)
            try data.encode(to: encoder)
        }
    }

    enum CodingKeys: String, CodingKey, CaseIterable {
        case object
    }
}