import Foundation

/// Where the action is. `preparing` while its work is built, and it cannot run yet. `ready` when it can run. `running` while its steps are sent. `executed` when every step succeeded. `failed` when the run ended before every step succeeded. `dismissed` when the owner chose not to run it. `superseded` when Whop retired it, such as for a newer action.
public enum RecommendedActionStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case preparing
    case ready
    case running
    case executed
    case failed
    case dismissed
    case superseded
}