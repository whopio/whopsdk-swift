import Foundation

/// How fast a page or a screen loaded. Times count from the start of the load, in milliseconds. Leave out a number that is not final, or that the client does not measure.
public struct EventInputPerformance: Codable, Hashable, Sendable {
    /// The number of those resources that the client's cache answered.
    public let cachedResourceCount: Int?
    /// Cumulative Layout Shift, a score with no unit.
    public let cls: Double?
    /// The CPU time that the load used.
    public let cpuMs: Int?
    /// The time until the first text or image showed (FCP).
    public let fcpMs: Int?
    /// The number of frames that the screen drew while it was visible.
    public let frameCount: Int?
    /// The number of frames that took longer than 700 milliseconds.
    public let frozenFrameCount: Int?
    /// The time until the page that the server rendered took input.
    public let hydrationMs: Int?
    /// Interaction to Next Paint.
    public let inpMs: Int?
    /// The time until the largest text block or image showed (LCP).
    public let lcpMs: Int?
    /// How the load started.
    public let loadType: EventInputPerformanceLoadType?
    /// The number of resources that the load requested.
    public let resourceCount: Int?
    /// The bytes of those resources on the network.
    public let resourceTransferBytes: Int?
    /// The number of scripts that the load requested.
    public let scriptCount: Int?
    /// The bytes of those scripts after decompression.
    public let scriptDecodedBytes: Int?
    /// The bytes of those scripts on the network.
    public let scriptTransferBytes: Int?
    /// The number of frames that took too long to draw.
    public let slowFrameCount: Int?
    /// Total Blocking Time.
    public let tbtMs: Int?
    /// Time to First Byte.
    public let ttfbMs: Int?
    /// Time to Initial Display. The client drew its first frame.
    public let ttidMs: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        cachedResourceCount: Int? = nil,
        cls: Double? = nil,
        cpuMs: Int? = nil,
        fcpMs: Int? = nil,
        frameCount: Int? = nil,
        frozenFrameCount: Int? = nil,
        hydrationMs: Int? = nil,
        inpMs: Int? = nil,
        lcpMs: Int? = nil,
        loadType: EventInputPerformanceLoadType? = nil,
        resourceCount: Int? = nil,
        resourceTransferBytes: Int? = nil,
        scriptCount: Int? = nil,
        scriptDecodedBytes: Int? = nil,
        scriptTransferBytes: Int? = nil,
        slowFrameCount: Int? = nil,
        tbtMs: Int? = nil,
        ttfbMs: Int? = nil,
        ttidMs: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.cachedResourceCount = cachedResourceCount
        self.cls = cls
        self.cpuMs = cpuMs
        self.fcpMs = fcpMs
        self.frameCount = frameCount
        self.frozenFrameCount = frozenFrameCount
        self.hydrationMs = hydrationMs
        self.inpMs = inpMs
        self.lcpMs = lcpMs
        self.loadType = loadType
        self.resourceCount = resourceCount
        self.resourceTransferBytes = resourceTransferBytes
        self.scriptCount = scriptCount
        self.scriptDecodedBytes = scriptDecodedBytes
        self.scriptTransferBytes = scriptTransferBytes
        self.slowFrameCount = slowFrameCount
        self.tbtMs = tbtMs
        self.ttfbMs = ttfbMs
        self.ttidMs = ttidMs
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cachedResourceCount = try container.decodeIfPresent(Int.self, forKey: .cachedResourceCount)
        self.cls = try container.decodeIfPresent(Double.self, forKey: .cls)
        self.cpuMs = try container.decodeIfPresent(Int.self, forKey: .cpuMs)
        self.fcpMs = try container.decodeIfPresent(Int.self, forKey: .fcpMs)
        self.frameCount = try container.decodeIfPresent(Int.self, forKey: .frameCount)
        self.frozenFrameCount = try container.decodeIfPresent(Int.self, forKey: .frozenFrameCount)
        self.hydrationMs = try container.decodeIfPresent(Int.self, forKey: .hydrationMs)
        self.inpMs = try container.decodeIfPresent(Int.self, forKey: .inpMs)
        self.lcpMs = try container.decodeIfPresent(Int.self, forKey: .lcpMs)
        self.loadType = try container.decodeIfPresent(EventInputPerformanceLoadType.self, forKey: .loadType)
        self.resourceCount = try container.decodeIfPresent(Int.self, forKey: .resourceCount)
        self.resourceTransferBytes = try container.decodeIfPresent(Int.self, forKey: .resourceTransferBytes)
        self.scriptCount = try container.decodeIfPresent(Int.self, forKey: .scriptCount)
        self.scriptDecodedBytes = try container.decodeIfPresent(Int.self, forKey: .scriptDecodedBytes)
        self.scriptTransferBytes = try container.decodeIfPresent(Int.self, forKey: .scriptTransferBytes)
        self.slowFrameCount = try container.decodeIfPresent(Int.self, forKey: .slowFrameCount)
        self.tbtMs = try container.decodeIfPresent(Int.self, forKey: .tbtMs)
        self.ttfbMs = try container.decodeIfPresent(Int.self, forKey: .ttfbMs)
        self.ttidMs = try container.decodeIfPresent(Int.self, forKey: .ttidMs)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.cachedResourceCount, forKey: .cachedResourceCount)
        try container.encodeIfPresent(self.cls, forKey: .cls)
        try container.encodeIfPresent(self.cpuMs, forKey: .cpuMs)
        try container.encodeIfPresent(self.fcpMs, forKey: .fcpMs)
        try container.encodeIfPresent(self.frameCount, forKey: .frameCount)
        try container.encodeIfPresent(self.frozenFrameCount, forKey: .frozenFrameCount)
        try container.encodeIfPresent(self.hydrationMs, forKey: .hydrationMs)
        try container.encodeIfPresent(self.inpMs, forKey: .inpMs)
        try container.encodeIfPresent(self.lcpMs, forKey: .lcpMs)
        try container.encodeIfPresent(self.loadType, forKey: .loadType)
        try container.encodeIfPresent(self.resourceCount, forKey: .resourceCount)
        try container.encodeIfPresent(self.resourceTransferBytes, forKey: .resourceTransferBytes)
        try container.encodeIfPresent(self.scriptCount, forKey: .scriptCount)
        try container.encodeIfPresent(self.scriptDecodedBytes, forKey: .scriptDecodedBytes)
        try container.encodeIfPresent(self.scriptTransferBytes, forKey: .scriptTransferBytes)
        try container.encodeIfPresent(self.slowFrameCount, forKey: .slowFrameCount)
        try container.encodeIfPresent(self.tbtMs, forKey: .tbtMs)
        try container.encodeIfPresent(self.ttfbMs, forKey: .ttfbMs)
        try container.encodeIfPresent(self.ttidMs, forKey: .ttidMs)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case cachedResourceCount = "cached_resource_count"
        case cls
        case cpuMs = "cpu_ms"
        case fcpMs = "fcp_ms"
        case frameCount = "frame_count"
        case frozenFrameCount = "frozen_frame_count"
        case hydrationMs = "hydration_ms"
        case inpMs = "inp_ms"
        case lcpMs = "lcp_ms"
        case loadType = "load_type"
        case resourceCount = "resource_count"
        case resourceTransferBytes = "resource_transfer_bytes"
        case scriptCount = "script_count"
        case scriptDecodedBytes = "script_decoded_bytes"
        case scriptTransferBytes = "script_transfer_bytes"
        case slowFrameCount = "slow_frame_count"
        case tbtMs = "tbt_ms"
        case ttfbMs = "ttfb_ms"
        case ttidMs = "ttid_ms"
    }
}