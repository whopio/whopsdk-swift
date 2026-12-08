import Foundation

/// What the product sells, which Whop uses to choose its tax code. See [Tax Categories](/api-reference/products/tax-categories) for what each value means. Omit to keep the current category. Once set, a category can't be cleared, so `null` returns a `400`. Returns a `409` (`tax_category_set_by_whop`) when Whop set a different category.
public enum UpdateProductsRequestTaxCategory: String, Codable, Hashable, CaseIterable, Sendable {
    case community
    case prerecorded
    case downloads
    case newsletter
    case bundle
    case livestreamBusiness = "livestream_business"
    case livestreamPersonal = "livestream_personal"
    case learningMembershipWithLibrary = "learning_membership_with_library"
    case learningMembershipLiveOnly = "learning_membership_live_only"
    case coachingBusiness = "coaching_business"
    case coachingPersonal = "coaching_personal"
    case softwareBusiness = "software_business"
    case softwarePersonal = "software_personal"
    case doneForYou = "done_for_you"
    case inPersonBusiness = "in_person_business"
    case inPersonSocial = "in_person_social"
    case physical
    case physicalBundle = "physical_bundle"
}