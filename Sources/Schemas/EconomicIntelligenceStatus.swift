import Foundation

/// `queued` waits for generation. `pending` is being generated or prepared. `ready` can run. `running` is sending its API calls. `executed` was carried out. `incomplete` ended before it was carried out. `superseded` was rejected or replaced.
public enum EconomicIntelligenceStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case queued
    case pending
    case ready
    case running
    case executed
    case incomplete
    case superseded
}