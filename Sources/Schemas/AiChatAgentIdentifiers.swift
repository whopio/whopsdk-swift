import Foundation

/// The AI agent that handles an AI chat.
public enum AiChatAgentIdentifiers: String, Codable, Hashable, CaseIterable, Sendable {
    case general
    case support
    case automationEditor = "automation_editor"
    case customerAgent = "customer_agent"
}