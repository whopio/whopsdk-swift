import Foundation

/// What the resource is. `chat` is a channel or group chat, such as a Slack channel. The customer's messages there land in their support chat, and replies go back to it.
public enum MemberExternalResourceType: String, Codable, Hashable, CaseIterable, Sendable {
    case chat
}