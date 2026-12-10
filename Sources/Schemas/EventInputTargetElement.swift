import Foundation

/// The element of an `impression` or a `click`. Positions and sizes are in logical pixels from the top-left corner of the page content.
public struct EventInputTargetElement: Codable, Hashable, Sendable {
    /// The height of the element.
    public let height: Int?
    /// Whether the element or one of its parents takes clicks. A click on an element that does not take clicks is a dead click.
    public let isInteractive: Bool?
    /// The key that you set on the element.
    public let key: String?
    /// The zero-based position of the element in its list.
    public let listIndex: Int?
    /// The horizontal position where the pointer or the finger hit, on a `click`.
    public let pointerX: Int?
    /// The vertical position where the pointer or the finger hit, on a `click`.
    public let pointerY: Int?
    /// The `role` attribute of the element, or its accessibility trait in an app.
    public let role: String?
    /// The HTML tag name, such as `button`.
    public let tag: String?
    /// The destination of a link.
    public let url: String?
    /// The width of the element.
    public let width: Int?
    /// The horizontal position of the element.
    public let x: Int?
    /// The vertical position of the element.
    public let y: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        height: Int? = nil,
        isInteractive: Bool? = nil,
        key: String? = nil,
        listIndex: Int? = nil,
        pointerX: Int? = nil,
        pointerY: Int? = nil,
        role: String? = nil,
        tag: String? = nil,
        url: String? = nil,
        width: Int? = nil,
        x: Int? = nil,
        y: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.height = height
        self.isInteractive = isInteractive
        self.key = key
        self.listIndex = listIndex
        self.pointerX = pointerX
        self.pointerY = pointerY
        self.role = role
        self.tag = tag
        self.url = url
        self.width = width
        self.x = x
        self.y = y
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.height = try container.decodeIfPresent(Int.self, forKey: .height)
        self.isInteractive = try container.decodeIfPresent(Bool.self, forKey: .isInteractive)
        self.key = try container.decodeIfPresent(String.self, forKey: .key)
        self.listIndex = try container.decodeIfPresent(Int.self, forKey: .listIndex)
        self.pointerX = try container.decodeIfPresent(Int.self, forKey: .pointerX)
        self.pointerY = try container.decodeIfPresent(Int.self, forKey: .pointerY)
        self.role = try container.decodeIfPresent(String.self, forKey: .role)
        self.tag = try container.decodeIfPresent(String.self, forKey: .tag)
        self.url = try container.decodeIfPresent(String.self, forKey: .url)
        self.width = try container.decodeIfPresent(Int.self, forKey: .width)
        self.x = try container.decodeIfPresent(Int.self, forKey: .x)
        self.y = try container.decodeIfPresent(Int.self, forKey: .y)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.height, forKey: .height)
        try container.encodeIfPresent(self.isInteractive, forKey: .isInteractive)
        try container.encodeIfPresent(self.key, forKey: .key)
        try container.encodeIfPresent(self.listIndex, forKey: .listIndex)
        try container.encodeIfPresent(self.pointerX, forKey: .pointerX)
        try container.encodeIfPresent(self.pointerY, forKey: .pointerY)
        try container.encodeIfPresent(self.role, forKey: .role)
        try container.encodeIfPresent(self.tag, forKey: .tag)
        try container.encodeIfPresent(self.url, forKey: .url)
        try container.encodeIfPresent(self.width, forKey: .width)
        try container.encodeIfPresent(self.x, forKey: .x)
        try container.encodeIfPresent(self.y, forKey: .y)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case height
        case isInteractive = "is_interactive"
        case key
        case listIndex = "list_index"
        case pointerX = "pointer_x"
        case pointerY = "pointer_y"
        case role
        case tag
        case url
        case width
        case x
        case y
    }
}