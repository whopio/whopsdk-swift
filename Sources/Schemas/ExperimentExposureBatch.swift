import Foundation

public struct ExperimentExposureBatch: Codable, Hashable, Sendable {
    /// Why a listed key was left out of `exposures`, by key: the error evaluating that key alone with `flag_key` returns. Present only when a key was left out.
    public let errors: [String: ExperimentExposureBatchErrorsValue]?
    public let exposures: [String: ExperimentExposure]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        errors: [String: ExperimentExposureBatchErrorsValue]? = nil,
        exposures: [String: ExperimentExposure],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.errors = errors
        self.exposures = exposures
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.errors = try container.decodeIfPresent([String: ExperimentExposureBatchErrorsValue].self, forKey: .errors)
        self.exposures = try container.decode([String: ExperimentExposure].self, forKey: .exposures)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.errors, forKey: .errors)
        try container.encode(self.exposures, forKey: .exposures)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case errors
        case exposures
    }
}