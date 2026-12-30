import Foundation

/// What the step does: `wait` holds the member for `config.delay_seconds`, `email` emails them, and `message` sends them a message from a team member. `handwritten_card` mails them a handwritten card from the account owner for $3, paid with the account's `handwritten_cards_payment_method` preference. `logic_branch` sends them down one of `config.branches`. A draft step can switch between `email`, `message` and `handwritten_card`, which clears `config`. A `wait` or a `logic_branch` can't become another kind of step, or the other way round.
public enum UpdateAutomationStepsRequestActionType: String, Codable, Hashable, CaseIterable, Sendable {
    case wait
    case email
    case message
    case handwrittenCard = "handwritten_card"
    case logicBranch = "logic_branch"
}