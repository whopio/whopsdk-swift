import Foundation

/// Channel kind. `private`: one-to-one or group chat. `community`: account-owned chat. `support`: account/customer conversation.
public enum CreateChannelsRequestKind: String, Codable, Hashable, CaseIterable, Sendable {
    case `private`
    case community
    case support
}