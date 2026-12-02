import Foundation

/// A short-lived provider grant for collecting one payment method type.
public struct CreateCardPresentSessionPaymentMethodTypesResponse: Codable, Hashable, Sendable {
    public let object: CreateCardPresentSessionPaymentMethodTypesResponseObject
    public let session: PaymentMethodTypeSessionCardPresent
    public let type: CreateCardPresentSessionPaymentMethodTypesResponseType
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        object: CreateCardPresentSessionPaymentMethodTypesResponseObject,
        session: PaymentMethodTypeSessionCardPresent,
        type: CreateCardPresentSessionPaymentMethodTypesResponseType,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.object = object
        self.session = session
        self.type = type
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.object = try container.decode(CreateCardPresentSessionPaymentMethodTypesResponseObject.self, forKey: .object)
        self.session = try container.decode(PaymentMethodTypeSessionCardPresent.self, forKey: .session)
        self.type = try container.decode(CreateCardPresentSessionPaymentMethodTypesResponseType.self, forKey: .type)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.object, forKey: .object)
        try container.encode(self.session, forKey: .session)
        try container.encode(self.type, forKey: .type)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case object
        case session
        case type
    }
}