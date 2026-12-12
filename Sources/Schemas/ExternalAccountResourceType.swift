import Foundation

/// What the resource is. `chat` is a channel or group chat, such as a Slack channel.
public enum ExternalAccountResourceType: String, Codable, Hashable, CaseIterable, Sendable {
    case chat
}