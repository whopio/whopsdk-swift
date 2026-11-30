import Foundation

public struct AccountSubaccountFeeMode: Codable, Hashable, Sendable {
    /// Whether the caller can change the mode through `PATCH`. True for the platform's team holding the `company:update_child_fees` scope, while a change is available.
    public let adjustable: Bool
    public let availableModes: [AccountSubaccountFeeModeAvailableModesItem]
    /// How this account charges its subaccounts. `inherit` charges subaccounts this account's rates. `subaccount_rates` charges subaccounts their own rates. `subaccount_rates_collect_difference` charges subaccounts their own rates. With `subaccount_rates_collect_difference`, this account receives the amount above its own rate.
    public let mode: AccountSubaccountFeeModeMode
    /// Why the caller cannot change the mode, or `null` when `adjustable`. `requires_whop` means that only Whop can make the next change.
    public let unadjustableReason: Nullable<AccountSubaccountFeeModeUnadjustableReason>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        adjustable: Bool,
        availableModes: [AccountSubaccountFeeModeAvailableModesItem],
        mode: AccountSubaccountFeeModeMode,
        unadjustableReason: Nullable<AccountSubaccountFeeModeUnadjustableReason>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.adjustable = adjustable
        self.availableModes = availableModes
        self.mode = mode
        self.unadjustableReason = unadjustableReason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.adjustable = try container.decode(Bool.self, forKey: .adjustable)
        self.availableModes = try container.decode([AccountSubaccountFeeModeAvailableModesItem].self, forKey: .availableModes)
        self.mode = try container.decode(AccountSubaccountFeeModeMode.self, forKey: .mode)
        self.unadjustableReason = try container.decode(Nullable<AccountSubaccountFeeModeUnadjustableReason>.self, forKey: .unadjustableReason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.adjustable, forKey: .adjustable)
        try container.encode(self.availableModes, forKey: .availableModes)
        try container.encode(self.mode, forKey: .mode)
        try container.encode(self.unadjustableReason, forKey: .unadjustableReason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case adjustable
        case availableModes = "available_modes"
        case mode
        case unadjustableReason = "unadjustable_reason"
    }
}