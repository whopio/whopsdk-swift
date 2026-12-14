import Foundation

/// Payment controls to change. Only `resolution_center_auto_refund` and `reserve` can change. Whop ignores the other fields, so you can send back the object from `GET`. `resolution_center_auto_refund` requires the `payment:resolution_center` and `company:balance:read` scopes. `reserve` requires `company:balance:read`.
public struct UpdateAccountsRequestPaymentControls: Codable, Hashable, Sendable {
    /// Who sets the subaccount's reserve, and the reserve itself. Send `set_by` `platform` with `percentage` to take the reserve, or `set_by` `whop` to hand it back to Whop. Only the platform that covers this subaccount's negative balances can change it, with its API key. Sending back the object from `GET` unchanged, or without `set_by`, changes nothing. A reserve applies to payments from now on and doesn't release funds already in reserve.
    public let reserve: UpdateAccountsRequestPaymentControlsReserve?
    /// Settings for automatic refunds of Resolution Center cases. Fields you leave out keep their value. A threshold change while `locked` is `true` returns a `403`. You can send back the object from `GET` unchanged.
    public let resolutionCenterAutoRefund: UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        reserve: UpdateAccountsRequestPaymentControlsReserve? = nil,
        resolutionCenterAutoRefund: UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.reserve = reserve
        self.resolutionCenterAutoRefund = resolutionCenterAutoRefund
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.reserve = try container.decodeIfPresent(UpdateAccountsRequestPaymentControlsReserve.self, forKey: .reserve)
        self.resolutionCenterAutoRefund = try container.decodeIfPresent(UpdateAccountsRequestPaymentControlsResolutionCenterAutoRefund.self, forKey: .resolutionCenterAutoRefund)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.reserve, forKey: .reserve)
        try container.encodeIfPresent(self.resolutionCenterAutoRefund, forKey: .resolutionCenterAutoRefund)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case reserve
        case resolutionCenterAutoRefund = "resolution_center_auto_refund"
    }
}