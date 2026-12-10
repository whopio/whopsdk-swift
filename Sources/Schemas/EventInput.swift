import Foundation

/// One event: an actor did something, and the event says what it means.
public struct EventInput: Codable, Hashable, Sendable {
    /// The account the event belongs to, prefixed `biz_`.
    public let accountId: String
    /// The person who did the act, and what you know about them.
    public let actor: EventInputActor?
    /// The postal address that the event is about, such as the billing address of a purchase.
    public let address: EventInputAddress?
    /// The share of events that the client kept, from 0 to 1. Leave it out when the client sends every event.
    public let appliedSampleRate: Double?
    /// The software that the actor used.
    public let client: EventInputClient?
    /// Your ID for this fact, such as an order number. Send the same key when a browser and a server report one fact. Whop merges the events of an account that have the same key.
    public let deduplicationKey: String?
    /// The device that ran the client.
    public let device: EventInputDevice?
    /// How long the act took, in milliseconds, such as the watch time of an `impression`. On a `log` event named `load`, the time until the page showed its content and took input.
    public let durationMs: Int?
    /// Why the act failed, or the error that the client saw. Send it with the `failure` outcome, or on a `log` event named `error`.
    public let error: EventInputError?
    /// The lines that the event is about, such as the lines of a cart or a purchase. The event's `value` is the total of the lines.
    public let items: [EventInputItemsItem]?
    /// Other properties of the event, keyed in snake_case, such as `plan_interval`. A key never repeats a field of the event. Each key has up to 64 characters.
    public let metadata: [String: String]?
    /// What the event means, in snake_case, such as `lead` or `purchase`. Use a standard name when one applies, else your own name. It never repeats `type`.
    public let name: String?
    /// The client's connection, as the client rates it. Whop sets the IP address and the location from the request.
    public let network: EventInputNetwork?
    /// When the event happened, as an ISO 8601 timestamp by the sender's clock. It must be in the last 5 minutes. Leave it out to use the time that Whop received the event.
    public let occurredAt: Date?
    /// Whether the act succeeded. Leave it out when the act has no result, or when you do not know it.
    public let outcome: EventInputOutcome?
    /// The page on the web, or the screen in an app. Sizes are in logical pixels.
    public let page: EventInputPage?
    /// How fast a page or a screen loaded. Times count from the start of the load, in milliseconds. Leave out a number that is not final, or that the client does not measure.
    public let performance: EventInputPerformance?
    /// When the client sent the event, as an ISO 8601 timestamp by the client's clock. Send it with `occurred_at` when the client holds events before it sends them. Whop uses the two times to correct the client's clock.
    public let sentAt: Date?
    /// The library that built the event.
    public let source: EventInputSource?
    /// The main thing that the actor acted on, such as the product of a product page.
    public let subject: EventInputSubject?
    /// The element of an `impression` or a `click`. Positions and sizes are in logical pixels from the top-left corner of the page content.
    public let targetElement: EventInputTargetElement?
    /// The main words that the actor wrote, such as a search term or the message of a form. Never send text that a system or a model wrote.
    public let text: String?
    /// What the actor did. A `view` is a page or a screen that became visible. A `submit` is input that the actor confirmed, such as a form. A `create` is a thing that the actor made, such as an order. A `log` is a fact that software recorded when nobody acted, such as an error.
    public let type: EventInputType
    /// What the event is worth, such as the price of a purchase. An event has one value.
    public let value: EventInputValue?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        accountId: String,
        actor: EventInputActor? = nil,
        address: EventInputAddress? = nil,
        appliedSampleRate: Double? = nil,
        client: EventInputClient? = nil,
        deduplicationKey: String? = nil,
        device: EventInputDevice? = nil,
        durationMs: Int? = nil,
        error: EventInputError? = nil,
        items: [EventInputItemsItem]? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        network: EventInputNetwork? = nil,
        occurredAt: Date? = nil,
        outcome: EventInputOutcome? = nil,
        page: EventInputPage? = nil,
        performance: EventInputPerformance? = nil,
        sentAt: Date? = nil,
        source: EventInputSource? = nil,
        subject: EventInputSubject? = nil,
        targetElement: EventInputTargetElement? = nil,
        text: String? = nil,
        type: EventInputType,
        value: EventInputValue? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.accountId = accountId
        self.actor = actor
        self.address = address
        self.appliedSampleRate = appliedSampleRate
        self.client = client
        self.deduplicationKey = deduplicationKey
        self.device = device
        self.durationMs = durationMs
        self.error = error
        self.items = items
        self.metadata = metadata
        self.name = name
        self.network = network
        self.occurredAt = occurredAt
        self.outcome = outcome
        self.page = page
        self.performance = performance
        self.sentAt = sentAt
        self.source = source
        self.subject = subject
        self.targetElement = targetElement
        self.text = text
        self.type = type
        self.value = value
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.accountId = try container.decode(String.self, forKey: .accountId)
        self.actor = try container.decodeIfPresent(EventInputActor.self, forKey: .actor)
        self.address = try container.decodeIfPresent(EventInputAddress.self, forKey: .address)
        self.appliedSampleRate = try container.decodeIfPresent(Double.self, forKey: .appliedSampleRate)
        self.client = try container.decodeIfPresent(EventInputClient.self, forKey: .client)
        self.deduplicationKey = try container.decodeIfPresent(String.self, forKey: .deduplicationKey)
        self.device = try container.decodeIfPresent(EventInputDevice.self, forKey: .device)
        self.durationMs = try container.decodeIfPresent(Int.self, forKey: .durationMs)
        self.error = try container.decodeIfPresent(EventInputError.self, forKey: .error)
        self.items = try container.decodeIfPresent([EventInputItemsItem].self, forKey: .items)
        self.metadata = try container.decodeIfPresent([String: String].self, forKey: .metadata)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.network = try container.decodeIfPresent(EventInputNetwork.self, forKey: .network)
        self.occurredAt = try container.decodeIfPresent(Date.self, forKey: .occurredAt)
        self.outcome = try container.decodeIfPresent(EventInputOutcome.self, forKey: .outcome)
        self.page = try container.decodeIfPresent(EventInputPage.self, forKey: .page)
        self.performance = try container.decodeIfPresent(EventInputPerformance.self, forKey: .performance)
        self.sentAt = try container.decodeIfPresent(Date.self, forKey: .sentAt)
        self.source = try container.decodeIfPresent(EventInputSource.self, forKey: .source)
        self.subject = try container.decodeIfPresent(EventInputSubject.self, forKey: .subject)
        self.targetElement = try container.decodeIfPresent(EventInputTargetElement.self, forKey: .targetElement)
        self.text = try container.decodeIfPresent(String.self, forKey: .text)
        self.type = try container.decode(EventInputType.self, forKey: .type)
        self.value = try container.decodeIfPresent(EventInputValue.self, forKey: .value)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.accountId, forKey: .accountId)
        try container.encodeIfPresent(self.actor, forKey: .actor)
        try container.encodeIfPresent(self.address, forKey: .address)
        try container.encodeIfPresent(self.appliedSampleRate, forKey: .appliedSampleRate)
        try container.encodeIfPresent(self.client, forKey: .client)
        try container.encodeIfPresent(self.deduplicationKey, forKey: .deduplicationKey)
        try container.encodeIfPresent(self.device, forKey: .device)
        try container.encodeIfPresent(self.durationMs, forKey: .durationMs)
        try container.encodeIfPresent(self.error, forKey: .error)
        try container.encodeIfPresent(self.items, forKey: .items)
        try container.encodeIfPresent(self.metadata, forKey: .metadata)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.network, forKey: .network)
        try container.encodeIfPresent(self.occurredAt, forKey: .occurredAt)
        try container.encodeIfPresent(self.outcome, forKey: .outcome)
        try container.encodeIfPresent(self.page, forKey: .page)
        try container.encodeIfPresent(self.performance, forKey: .performance)
        try container.encodeIfPresent(self.sentAt, forKey: .sentAt)
        try container.encodeIfPresent(self.source, forKey: .source)
        try container.encodeIfPresent(self.subject, forKey: .subject)
        try container.encodeIfPresent(self.targetElement, forKey: .targetElement)
        try container.encodeIfPresent(self.text, forKey: .text)
        try container.encode(self.type, forKey: .type)
        try container.encodeIfPresent(self.value, forKey: .value)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case accountId = "account_id"
        case actor
        case address
        case appliedSampleRate = "applied_sample_rate"
        case client
        case deduplicationKey = "deduplication_key"
        case device
        case durationMs = "duration_ms"
        case error
        case items
        case metadata
        case name
        case network
        case occurredAt = "occurred_at"
        case outcome
        case page
        case performance
        case sentAt = "sent_at"
        case source
        case subject
        case targetElement = "target_element"
        case text
        case type
        case value
    }
}