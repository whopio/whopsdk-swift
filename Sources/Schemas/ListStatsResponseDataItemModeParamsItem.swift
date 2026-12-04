import Foundation

public struct ListStatsResponseDataItemModeParamsItem: Codable, Hashable, Sendable {
    /// Value of `mode`.
    public let mode: ListStatsResponseDataItemModeParamsItemMode
    /// Params that name the account or user whose figures a read in the mode covers. Empty when the mode takes no account. Pass one of them, unless the credential acts for one account. `account_ids` takes 1 to 50 accounts.
    public let params: [ListStatsResponseDataItemModeParamsItemParamsItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        mode: ListStatsResponseDataItemModeParamsItemMode,
        params: [ListStatsResponseDataItemModeParamsItemParamsItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.mode = mode
        self.params = params
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.mode = try container.decode(ListStatsResponseDataItemModeParamsItemMode.self, forKey: .mode)
        self.params = try container.decode([ListStatsResponseDataItemModeParamsItemParamsItem].self, forKey: .params)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.mode, forKey: .mode)
        try container.encode(self.params, forKey: .params)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case mode
        case params
    }
}