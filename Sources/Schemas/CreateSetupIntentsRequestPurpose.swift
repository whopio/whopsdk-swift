import Foundation

/// What the saved payment method will pay for. Set to `ads_billing` to save a card that pays for Whop Ads on `account_id`. Whop Ads charges the card, so Whop Ads verifies it. This helps reduce security declines on ad payments. `ads_billing` requires `ad_campaign:create` on `account_id`. The buyer always completes a 3D Secure challenge. Omit it for any other payment method.
public enum CreateSetupIntentsRequestPurpose: String, Codable, Hashable, CaseIterable, Sendable {
    case adsBilling = "ads_billing"
}