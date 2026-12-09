import Foundation

/// `previewing` reads the source. `ready` has a preview and waits for you to start it. `running` writes the data. `completed` and `failed` are final.
public enum ImportStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case previewing
    case ready
    case running
    case completed
    case failed
}