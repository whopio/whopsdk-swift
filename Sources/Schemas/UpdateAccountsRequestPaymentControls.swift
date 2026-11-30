import Foundation

/// Payment controls to change. Only `resolution_center_auto_refund` can change. Whop ignores the other fields, so you can send back the object from `GET`. Requires the `payment:resolution_center` and `company:balance:read` scopes.
public struct UpdateAccountsRequestPaymentControls: Codable, Hashable, Sendable {
    /// Settings for automatic refunds of Resolution Center cases. Fields you leave out keep their value. A threshold change while `locked` is `true` returns a `403`. You can send back the object from `GET` unchanged.
    public let resolutionCenterAutoRefund: UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        resolutionCenterAutoRefund: UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.resolutionCenterAutoRefund = resolutionCenterAutoRefund
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.resolutionCenterAutoRefund = try container.decodeIfPresent(UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund.self, forKey: .resolutionCenterAutoRefund)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.resolutionCenterAutoRefund, forKey: .resolutionCenterAutoRefund)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case resolutionCenterAutoRefund = "resolution_center_auto_refund"
    }
}