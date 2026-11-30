import Foundation

/// Selfie check of the person. Individual verifications only. `null` when the verification has no selfie check.
public struct ListVerificationsResponseDataItemSelfie: Codable, Hashable, Sendable {
    /// How the selfie is taken. `liveness` is a live camera check. `upload` is a photo sent as a file.
    public let capture: ListVerificationsResponseDataItemSelfieCapture
    /// Review result of the selfie check. `pending` until the review ends.
    public let status: ListVerificationsResponseDataItemSelfieStatus
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        capture: ListVerificationsResponseDataItemSelfieCapture,
        status: ListVerificationsResponseDataItemSelfieStatus,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.capture = capture
        self.status = status
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.capture = try container.decode(ListVerificationsResponseDataItemSelfieCapture.self, forKey: .capture)
        self.status = try container.decode(ListVerificationsResponseDataItemSelfieStatus.self, forKey: .status)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.capture, forKey: .capture)
        try container.encode(self.status, forKey: .status)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case capture
        case status
    }
}