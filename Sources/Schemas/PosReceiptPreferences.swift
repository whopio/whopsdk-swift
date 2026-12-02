import Foundation

public struct PosReceiptPreferences: Codable, Hashable, Sendable {
    /// Message printed at the bottom of the receipt, up to 300 characters. An empty string prints no message.
    public let footerMessage: String
    /// Message printed under the business name, up to 120 characters. An empty string prints no message.
    public let headerMessage: String
    /// Logo printed at the top of the receipt. `null` when the receipt prints no logo.
    public let logo: Nullable<PosReceiptLogo>
    /// Width of the receipt paper. `null` when each register uses the width of its own printer.
    public let paperWidth: Nullable<PosReceiptPreferencesPaperWidth>
    /// Whether each register prints a receipt when a sale completes. `false` by default.
    public let printAfterSales: Bool
    public let qrCodes: [PosReceiptQrCode]
    /// Return policy printed at the bottom of the receipt, up to 500 characters. An empty string prints no policy.
    public let returnPolicy: String
    /// Whether the receipt prints the business address. `false` by default.
    public let showAddress: Bool
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        footerMessage: String,
        headerMessage: String,
        logo: Nullable<PosReceiptLogo>,
        paperWidth: Nullable<PosReceiptPreferencesPaperWidth>,
        printAfterSales: Bool,
        qrCodes: [PosReceiptQrCode],
        returnPolicy: String,
        showAddress: Bool,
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
        self.footerMessage = try container.decode(String.self, forKey: .footerMessage)
        self.headerMessage = try container.decode(String.self, forKey: .headerMessage)
        self.logo = try container.decode(Nullable<PosReceiptLogo>.self, forKey: .logo)
        self.paperWidth = try container.decode(Nullable<PosReceiptPreferencesPaperWidth>.self, forKey: .paperWidth)
        self.printAfterSales = try container.decode(Bool.self, forKey: .printAfterSales)
        self.qrCodes = try container.decode([PosReceiptQrCode].self, forKey: .qrCodes)
        self.returnPolicy = try container.decode(String.self, forKey: .returnPolicy)
        self.showAddress = try container.decode(Bool.self, forKey: .showAddress)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.footerMessage, forKey: .footerMessage)
        try container.encode(self.headerMessage, forKey: .headerMessage)
        try container.encode(self.logo, forKey: .logo)
        try container.encode(self.paperWidth, forKey: .paperWidth)
        try container.encode(self.printAfterSales, forKey: .printAfterSales)
        try container.encode(self.qrCodes, forKey: .qrCodes)
        try container.encode(self.returnPolicy, forKey: .returnPolicy)
        try container.encode(self.showAddress, forKey: .showAddress)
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