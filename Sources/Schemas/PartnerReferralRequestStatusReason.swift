import Foundation

/// Why the request reached its status. `expired` means a lead offer got no answer before `expires_at`. `passed` means the partner turned down a lead offer. `withdrawn` means the partner cancelled their own request. `null` for any other status.
public enum PartnerReferralRequestStatusReason: String, Codable, Hashable, CaseIterable, Sendable {
    case expired
    case passed
    case withdrawn
}