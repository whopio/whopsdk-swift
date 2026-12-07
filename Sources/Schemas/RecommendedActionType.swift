import Foundation

/// What kind of change the action makes. New values can be added, so skip an action whose type you do not know.
public enum RecommendedActionType: String, Codable, Hashable, CaseIterable, Sendable {
    case addCancelOffer = "add_cancel_offer"
    case createMessageAutomation = "create_message_automation"
    case createEmailAutomation = "create_email_automation"
    case improveLandingPage = "improve_landing_page"
    case fixBrokenWebsite = "fix_broken_website"
    case cloneAndAbTestSite = "clone_and_ab_test_site"
    case createWebsite = "create_website"
    case optimizeCheckout = "optimize_checkout"
}