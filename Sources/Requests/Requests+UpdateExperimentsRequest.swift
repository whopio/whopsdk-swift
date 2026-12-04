import Foundation

extension Requests {
    public struct UpdateExperimentsRequest: Codable, Hashable, Sendable {
        public let control: UpdateExperimentsRequestControl?
        /// How the experiment is decided. `autopilot` ends it as soon as a result is outside the margin of error, shipping the arm that won or keeping control if it lost. If its window passes with no clear result, `autopilot` keeps control. `require_approval` leaves every arm serving for the owner to end. Send `null` to leave it to the owner. Not accepted on feature flags. Omit to leave unchanged.
        public let decisionMode: Nullable<UpdateExperimentsRequestDecisionMode>?
        /// Omit to leave unchanged. Send an empty string to clear it. Not accepted on feature flags. When setting it, structure it as "If we [change] for [cohort], then [measurable behavior] will [increase/decrease], resulting in [business outcome], because [evidence]. Created by [name]." same as on create.
        public let hypothesis: Nullable<String>?
        /// Resource owned by the account that this experiment is bound to, such as an app or product. `null` when unbound. Fixed once the experiment first activates.
        public let relatedResource: ExperimentResourceReference?
        /// Rules that decide which subjects qualify for the experiment. A subject that matches an `exclude` rule never qualifies. When there are `include` rules, a subject must match one of them and fall within its `pass_percentage`. Empty means every subject qualifies. Must be empty for a `beforeafter` experiment.
        public let targetingRules: [UpdateExperimentsRequestTargetingRulesItem]?
        /// Grow treatment allocation. Pass every existing treatment with an equal-or-higher weight; append new names to add arms. Weights never decrease and arms are never removed. Omit to leave unchanged.
        public let variants: [UpdateExperimentsRequestVariantsItem]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            control: UpdateExperimentsRequestControl? = nil,
            decisionMode: Nullable<UpdateExperimentsRequestDecisionMode>? = nil,
            hypothesis: Nullable<String>? = nil,
            relatedResource: ExperimentResourceReference? = nil,
            targetingRules: [UpdateExperimentsRequestTargetingRulesItem]? = nil,
            variants: [UpdateExperimentsRequestVariantsItem]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.control = control
            self.decisionMode = decisionMode
            self.hypothesis = hypothesis
            self.relatedResource = relatedResource
            self.targetingRules = targetingRules
            self.variants = variants
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.control = try container.decodeIfPresent(UpdateExperimentsRequestControl.self, forKey: .control)
            self.decisionMode = try container.decodeNullableIfPresent(UpdateExperimentsRequestDecisionMode.self, forKey: .decisionMode)
            self.hypothesis = try container.decodeNullableIfPresent(String.self, forKey: .hypothesis)
            self.relatedResource = try container.decodeIfPresent(ExperimentResourceReference.self, forKey: .relatedResource)
            self.targetingRules = try container.decodeIfPresent([UpdateExperimentsRequestTargetingRulesItem].self, forKey: .targetingRules)
            self.variants = try container.decodeIfPresent([UpdateExperimentsRequestVariantsItem].self, forKey: .variants)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.control, forKey: .control)
            try container.encodeNullableIfPresent(self.decisionMode, forKey: .decisionMode)
            try container.encodeNullableIfPresent(self.hypothesis, forKey: .hypothesis)
            try container.encodeIfPresent(self.relatedResource, forKey: .relatedResource)
            try container.encodeIfPresent(self.targetingRules, forKey: .targetingRules)
            try container.encodeIfPresent(self.variants, forKey: .variants)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case control
            case decisionMode = "decision_mode"
            case hypothesis
            case relatedResource = "related_resource"
            case targetingRules = "targeting_rules"
            case variants
        }
    }
}