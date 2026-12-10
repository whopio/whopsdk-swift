import Foundation

/// What the actor did. A `view` is a page or a screen that became visible. A `submit` is input that the actor confirmed, such as a form. A `create` is a thing that the actor made, such as an order. A `log` is a fact that software recorded when nobody acted, such as an error.
public enum EventInputType: String, Codable, Hashable, CaseIterable, Sendable {
    case view
    case impression
    case click
    case input
    case submit
    case identify
    case create
    case update
    case delete
    case log
}