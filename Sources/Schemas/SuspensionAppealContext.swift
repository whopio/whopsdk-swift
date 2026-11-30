import Foundation

public struct SuspensionAppealContext: Codable, Hashable, Sendable {
    public let accounts: [SuspensionAppealAccount]
    /// Whether the caller can file this appeal.
    public let canSubmit: Bool
    /// The statement the appellant signs by submitting.
    public let declaration: String
    /// Business questions apply whenever the submission covers a business.
    public let formSubject: SuspensionAppealContextFormSubject
    public let receipts: [SuspensionAppealPayment]
    /// The suspended account this context describes.
    public let subject: SuspensionAppealSubject
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accounts: [SuspensionAppealAccount],
        canSubmit: Bool,
        declaration: String,
        formSubject: SuspensionAppealContextFormSubject,
        receipts: [SuspensionAppealPayment],
        subject: SuspensionAppealSubject,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accounts = accounts
        self.canSubmit = canSubmit
        self.declaration = declaration
        self.formSubject = formSubject
        self.receipts = receipts
        self.subject = subject
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accounts = try container.decode([SuspensionAppealAccount].self, forKey: .accounts)
        self.canSubmit = try container.decode(Bool.self, forKey: .canSubmit)
        self.declaration = try container.decode(String.self, forKey: .declaration)
        self.formSubject = try container.decode(SuspensionAppealContextFormSubject.self, forKey: .formSubject)
        self.receipts = try container.decode([SuspensionAppealPayment].self, forKey: .receipts)
        self.subject = try container.decode(SuspensionAppealSubject.self, forKey: .subject)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accounts, forKey: .accounts)
        try container.encode(self.canSubmit, forKey: .canSubmit)
        try container.encode(self.declaration, forKey: .declaration)
        try container.encode(self.formSubject, forKey: .formSubject)
        try container.encode(self.receipts, forKey: .receipts)
        try container.encode(self.subject, forKey: .subject)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accounts
        case canSubmit = "can_submit"
        case declaration
        case formSubject = "form_subject"
        case receipts
        case subject
    }
}