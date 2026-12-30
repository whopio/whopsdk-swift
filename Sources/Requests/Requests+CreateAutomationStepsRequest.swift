import Foundation

extension Requests {
    public struct CreateAutomationStepsRequest: Codable, Hashable, Sendable {
        /// What the step does: `wait` holds the member for `config.delay_seconds`, `email` emails them, and `message` sends them a message from a team member. `handwritten_card` mails them a handwritten card from the account owner for $3, paid with the account's `handwritten_cards_payment_method` preference. `logic_branch` sends them down one of `config.branches`. A draft step can switch between `email`, `message` and `handwritten_card`, which clears `config`. A `wait` or a `logic_branch` can't become another kind of step, or the other way round.
        public let actionType: CreateAutomationStepsRequestActionType
        /// ID of the automation to add the step to, prefixed `ato_`.
        public let automationId: String
        public let config: AutomationStepConfig?
        /// The branch of `previous_step_id` the new step runs on, as that step's `config.branches` spells it. Required when the previous step is a `logic_branch`.
        public let previousStepBranch: Nullable<String>?
        /// ID of the draft step the new one runs after, prefixed `atos_`. Leave it out to make the new step run first.
        public let previousStepId: Nullable<String>?
        /// The TSX module for an `email`, `message`, `handwritten_card` or `logic_branch` step. You can save incomplete drafts. To publish, export `example`, `load` and a default function. `example` is a preview object or a function that returns one. `load(input)` reads member data and returns an object with the same fields. For a sending step, `load` can also return `message.skip()` from `whop:message`. The default function receives the object and returns `message.send()` from `whop:message` or a branch name from `config.branches`. `message.exit()` is deprecated. To take members out of the automation, use a `logic_branch` step with a branch that has no steps. An `email` step sends its `subject`, its `react` element as the body and its `text` as the plain-text part. A `message` step sends its `text`. A `handwritten_card` step writes its `text` on the card, up to 500 characters with no emoji. The code can import `react` and `@react-email/components`. It reads the account through the `whop` client from `whop:message`, which can only read. That client holds every account-level `:read` permission that both the admin role and Whop AI hold, except `payout:account:read`, as listed for previewing a step. Setting it, or previewing the step, needs every one of those permissions. Up to 64,000 characters. `null` on a `wait`, and until it is written.
        public let sourceCode: Nullable<String>?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            actionType: CreateAutomationStepsRequestActionType,
            automationId: String,
            config: AutomationStepConfig? = nil,
            previousStepBranch: Nullable<String>? = nil,
            previousStepId: Nullable<String>? = nil,
            sourceCode: Nullable<String>? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.actionType = actionType
            self.automationId = automationId
            self.config = config
            self.previousStepBranch = previousStepBranch
            self.previousStepId = previousStepId
            self.sourceCode = sourceCode
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.actionType = try container.decode(CreateAutomationStepsRequestActionType.self, forKey: .actionType)
            self.automationId = try container.decode(String.self, forKey: .automationId)
            self.config = try container.decodeIfPresent(AutomationStepConfig.self, forKey: .config)
            self.previousStepBranch = try container.decodeNullableIfPresent(String.self, forKey: .previousStepBranch)
            self.previousStepId = try container.decodeNullableIfPresent(String.self, forKey: .previousStepId)
            self.sourceCode = try container.decodeNullableIfPresent(String.self, forKey: .sourceCode)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.actionType, forKey: .actionType)
            try container.encode(self.automationId, forKey: .automationId)
            try container.encodeIfPresent(self.config, forKey: .config)
            try container.encodeNullableIfPresent(self.previousStepBranch, forKey: .previousStepBranch)
            try container.encodeNullableIfPresent(self.previousStepId, forKey: .previousStepId)
            try container.encodeNullableIfPresent(self.sourceCode, forKey: .sourceCode)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case actionType = "action_type"
            case automationId = "automation_id"
            case config
            case previousStepBranch = "previous_step_branch"
            case previousStepId = "previous_step_id"
            case sourceCode = "source_code"
        }
    }
}