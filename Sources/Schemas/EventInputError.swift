import Foundation

/// Why the act failed, or the error that the client saw. Send it with the `failure` outcome, or on a `log` event named `error`.
public struct EventInputError: Codable, Hashable, Sendable {
    /// A stable code in snake_case to group errors on, such as `card_declined`.
    public let code: String
    /// Whether the code caught the exception.
    public let isHandled: Bool?
    /// The message of the exception.
    public let message: String?
    /// The stack trace, as the runtime formats it.
    public let stackTrace: String?
    /// The class of the exception, as the runtime names it, such as `TypeError`.
    public let type: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: String,
        isHandled: Bool? = nil,
        message: String? = nil,
        stackTrace: String? = nil,
        type: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.isHandled = isHandled
        self.message = message
        self.stackTrace = stackTrace
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(String.self, forKey: .code)
        self.isHandled = try container.decodeIfPresent(Bool.self, forKey: .isHandled)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.stackTrace = try container.decodeIfPresent(String.self, forKey: .stackTrace)
        self.type = try container.decodeIfPresent(String.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encodeIfPresent(self.isHandled, forKey: .isHandled)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeIfPresent(self.stackTrace, forKey: .stackTrace)
        try container.encodeIfPresent(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case isHandled = "is_handled"
        case message
        case stackTrace = "stack_trace"
        case type
    }
}