import Foundation

/// Where the domain is moving. `internal` is another Whop account. `external` is another registrar.
public enum DomainTransferDestination: String, Codable, Hashable, CaseIterable, Sendable {
    case `internal`
    case external
}