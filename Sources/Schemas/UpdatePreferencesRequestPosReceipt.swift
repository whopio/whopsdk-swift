import Foundation

/// Receipt that every register of the account's point of sale prints. Requires the `company:manage_checkout` scope on your API key.
public struct UpdatePreferencesRequestPosReceipt: Codable, Hashable, Sendable {
    /// Message printed at the bottom of the receipt. Pass `null` or an empty string to print no message.
    public let footerMessage: Nullable<String>?
    /// Message printed under the business name. Pass `null` or an empty string to print no message.
    public let headerMessage: Nullable<String>?
    /// Logo printed at the top of the receipt. Its fields merge with the saved logo. Pass `null` to print no logo.
    public let logo: Nullable<UpdatePreferencesRequestPosReceiptLogo>?
    /// Width of the receipt paper. Pass `null` to use the width of each register's printer.
    public let paperWidth: Nullable<UpdatePreferencesRequestPosReceiptPaperWidth>?
    /// Whether each register prints a receipt when a sale completes.
    public let printAfterSales: Bool?
    /// QR codes printed at the bottom of the receipt, in order. The list is replaced as a whole. Pass `null` or an empty list to print no codes.
    public let qrCodes: Nullable<[UpdatePreferencesRequestPosReceiptQrCodesItem]>?
    /// Return policy printed at the bottom of the receipt. Pass `null` or an empty string to print no policy.
    public let returnPolicy: Nullable<String>?
    /// Whether the receipt prints the business address.
    public let showAddress: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        footerMessage: Nullable<String>? = nil,
        headerMessage: Nullable<String>? = nil,
        logo: Nullable<UpdatePreferencesRequestPosReceiptLogo>? = nil,
        paperWidth: Nullable<UpdatePreferencesRequestPosReceiptPaperWidth>? = nil,
        printAfterSales: Bool? = nil,
        qrCodes: Nullable<[UpdatePreferencesRequestPosReceiptQrCodesItem]>? = nil,
        returnPolicy: Nullable<String>? = nil,
        showAddress: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.footerMessage = footerMessage
        self.headerMessage = headerMessage
        self.logo = logo
        self.paperWidth = paperWidth
        self.printAfterSales = printAfterSales
        self.qrCodes = qrCodes
        self.returnPolicy = returnPolicy
        self.showAddress = showAddress
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.footerMessage = try container.decodeNullableIfPresent(String.self, forKey: .footerMessage)
        self.headerMessage = try container.decodeNullableIfPresent(String.self, forKey: .headerMessage)
        self.logo = try container.decodeNullableIfPresent(UpdatePreferencesRequestPosReceiptLogo.self, forKey: .logo)
        self.paperWidth = try container.decodeNullableIfPresent(UpdatePreferencesRequestPosReceiptPaperWidth.self, forKey: .paperWidth)
        self.printAfterSales = try container.decodeIfPresent(Bool.self, forKey: .printAfterSales)
        self.qrCodes = try container.decodeNullableIfPresent([UpdatePreferencesRequestPosReceiptQrCodesItem].self, forKey: .qrCodes)
        self.returnPolicy = try container.decodeNullableIfPresent(String.self, forKey: .returnPolicy)
        self.showAddress = try container.decodeIfPresent(Bool.self, forKey: .showAddress)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeNullableIfPresent(self.footerMessage, forKey: .footerMessage)
        try container.encodeNullableIfPresent(self.headerMessage, forKey: .headerMessage)
        try container.encodeNullableIfPresent(self.logo, forKey: .logo)
        try container.encodeNullableIfPresent(self.paperWidth, forKey: .paperWidth)
        try container.encodeIfPresent(self.printAfterSales, forKey: .printAfterSales)
        try container.encodeNullableIfPresent(self.qrCodes, forKey: .qrCodes)
        try container.encodeNullableIfPresent(self.returnPolicy, forKey: .returnPolicy)
        try container.encodeIfPresent(self.showAddress, forKey: .showAddress)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case footerMessage = "footer_message"
        case headerMessage = "header_message"
        case logo
        case paperWidth = "paper_width"
        case printAfterSales = "print_after_sales"
        case qrCodes = "qr_codes"
        case returnPolicy = "return_policy"
        case showAddress = "show_address"
    }
}