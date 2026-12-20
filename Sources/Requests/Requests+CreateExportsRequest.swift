import Foundation

extension Requests {
    public struct CreateExportsRequest: Codable, Hashable, Sendable {
        /// The account to export from, prefixed `biz_`. Defaults to the credential's account.
        public let accountId: String?
        /// Column keys to include. Empty means all columns for the resource.
        public let columns: [String]?
        /// Resource-specific filters. For a native REST resource, such as `payouts`, `transfers`, or `products`, these are the query parameters of its list endpoint. For a dashboard table, they are the table's filters. For `members`, profile and spending filters search only the account's newest 90,000 member records, including drafts, as of the export request. For `tax_reports`, pass `document_type`, `from`, and `to`. Pass no other filters. `document_type` is `jurisdiction_report`, `transaction_report`, or `remittance_letter`. `jurisdiction_report` is a CSV of sales and tax totals for each tax jurisdiction. `transaction_report` is a CSV with one row for each sale, refund, or lost dispute and tax jurisdiction. `remittance_letter` is a PDF of the tax Whop collected and remits for the account. `from` and `to` are ISO 8601 timestamps or dates that cover at most 366 days. A date starts at midnight in `timezone`. A period with nothing to report completes with `download_url` set to `null`.
        public let filters: [String: JSONValue]?
        /// The resource to export, such as `payouts`, `receipts`, or `members`.
        public let resource: CreateExportsRequestResource
        /// Whether to send an email when the export is ready. Defaults to `true`.
        public let sendEmail: Bool?
        /// IANA timezone for date columns, such as `America/New_York`. Defaults to `UTC`.
        public let timezone: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            accountId: String? = nil,
            columns: [String]? = nil,
            filters: [String: JSONValue]? = nil,
            resource: CreateExportsRequestResource,
            sendEmail: Bool? = nil,
            timezone: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.accountId = accountId
            self.columns = columns
            self.filters = filters
            self.resource = resource
            self.sendEmail = sendEmail
            self.timezone = timezone
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.accountId = try container.decodeIfPresent(String.self, forKey: .accountId)
            self.columns = try container.decodeIfPresent([String].self, forKey: .columns)
            self.filters = try container.decodeIfPresent([String: JSONValue].self, forKey: .filters)
            self.resource = try container.decode(CreateExportsRequestResource.self, forKey: .resource)
            self.sendEmail = try container.decodeIfPresent(Bool.self, forKey: .sendEmail)
            self.timezone = try container.decodeIfPresent(String.self, forKey: .timezone)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.accountId, forKey: .accountId)
            try container.encodeIfPresent(self.columns, forKey: .columns)
            try container.encodeIfPresent(self.filters, forKey: .filters)
            try container.encode(self.resource, forKey: .resource)
            try container.encodeIfPresent(self.sendEmail, forKey: .sendEmail)
            try container.encodeIfPresent(self.timezone, forKey: .timezone)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case accountId = "account_id"
            case columns
            case filters
            case resource
            case sendEmail = "send_email"
            case timezone
        }
    }
}