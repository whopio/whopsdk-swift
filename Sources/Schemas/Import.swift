import Foundation

public struct Import: Codable, Hashable, Sendable {
    /// The account the data is imported into, prefixed `biz_`.
    public let accountId: String
    /// When the import ended, as an ISO 8601 timestamp. Null while it runs.
    public let completedAt: Nullable<String>
    /// When the import was created, as an ISO 8601 timestamp.
    public let createdAt: String
    /// How many records failed in all.
    public let errorCount: Int
    /// Why the whole import failed. Null otherwise.
    public let errorMessage: Nullable<String>
    public let errors: [ImportFailure]
    /// Import ID, prefixed `imp_`.
    public let id: String
    public let preview: [ImportPreview]
    public let results: [ImportCount]
    /// Where the data comes from, like `jobber` or `shopify`.
    public let source: ImportSource
    /// When the import started writing, as an ISO 8601 timestamp.
    public let startedAt: Nullable<String>
    /// `previewing` reads the source. `ready` has a preview and waits for you to start it. `running` writes the data. `awaiting_transfer` is a Stripe import that wrote everything it could and waits for Stripe to send the saved cards, which subscriptions and payment methods need. `completed` and `failed` are final.
    public let status: ImportStatus
    public let types: [ImportTypesItem]
    /// When the import last changed, as an ISO 8601 timestamp.
    public let updatedAt: String
    /// The store or creator page address. Null for file and Stripe sources.
    public let url: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String,
        completedAt: Nullable<String>,
        createdAt: String,
        errorCount: Int,
        errorMessage: Nullable<String>,
        errors: [ImportFailure],
        id: String,
        preview: [ImportPreview],
        results: [ImportCount],
        source: ImportSource,
        startedAt: Nullable<String>,
        status: ImportStatus,
        types: [ImportTypesItem],
        updatedAt: String,
        url: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.completedAt = completedAt
        self.createdAt = createdAt
        self.errorCount = errorCount
        self.errorMessage = errorMessage
        self.errors = errors
        self.id = id
        self.preview = preview
        self.results = results
        self.source = source
        self.startedAt = startedAt
        self.status = status
        self.types = types
        self.updatedAt = updatedAt
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.completedAt = try container.decode(Nullable<String>.self, forKey: .completedAt)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.errorCount = try container.decode(Int.self, forKey: .errorCount)
        self.errorMessage = try container.decode(Nullable<String>.self, forKey: .errorMessage)
        self.errors = try container.decode([ImportFailure].self, forKey: .errors)
        self.id = try container.decode(String.self, forKey: .id)
        self.preview = try container.decode([ImportPreview].self, forKey: .preview)
        self.results = try container.decode([ImportCount].self, forKey: .results)
        self.source = try container.decode(ImportSource.self, forKey: .source)
        self.startedAt = try container.decode(Nullable<String>.self, forKey: .startedAt)
        self.status = try container.decode(ImportStatus.self, forKey: .status)
        self.types = try container.decode([ImportTypesItem].self, forKey: .types)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.url = try container.decode(Nullable<String>.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encode(self.completedAt, forKey: .completedAt)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.errorCount, forKey: .errorCount)
        try container.encode(self.errorMessage, forKey: .errorMessage)
        try container.encode(self.errors, forKey: .errors)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.preview, forKey: .preview)
        try container.encode(self.results, forKey: .results)
        try container.encode(self.source, forKey: .source)
        try container.encode(self.startedAt, forKey: .startedAt)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.types, forKey: .types)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case completedAt = "completed_at"
        case createdAt = "created_at"
        case errorCount = "error_count"
        case errorMessage = "error_message"
        case errors
        case id
        case preview
        case results
        case source
        case startedAt = "started_at"
        case status
        case types
        case updatedAt = "updated_at"
        case url
    }
}