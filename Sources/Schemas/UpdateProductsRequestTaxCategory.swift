import Foundation

/// Category of what the product sells. Whop uses it to choose the tax code of the product. On direct sales when the account's `tax_remitted_by` is `self`, a tax code on the product or the account takes priority. See [Tax Categories](/api-reference/products/tax-categories) for the meaning of each value. You cannot remove a category after you set it. A `null` value returns a `400`. If Whop set the category, an update that sends a different category returns a `409` with the code `tax_category_set_by_whop`.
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