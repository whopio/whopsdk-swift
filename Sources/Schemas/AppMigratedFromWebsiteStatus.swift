import Foundation

/// `building` while Whop is still rebuilding the site, `ready` once the rebuilt site is drafted and waiting for the owner to publish it.
public enum AppMigratedFromWebsiteStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case building
    case ready
}