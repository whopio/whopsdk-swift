import Foundation

/// Use charge_now to charge the upgrade price difference for the rest of the current period. This requires payment:charge. Clear any scheduled variant change before using charge_now. Use none to switch without charging proration.
public enum ChangeVariantMembershipsRequestProrationBehavior: String, Codable, Hashable, CaseIterable, Sendable {
    case chargeNow = "charge_now"
    case none
}