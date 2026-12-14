import Foundation

/// The platform to connect the external account on. Use `tiktok` to connect the authenticated user’s TikTok profile, `linkedin` for their LinkedIn profile, `youtube` for their YouTube channel, or `x` for their X profile. Use `stripe` to let Whop read the past payments of the account’s Stripe account: pass `account_id`, and the user installs Whop’s app in Stripe. Use `square` to let Whop read the past payments of the account’s Square account: pass `account_id`, and the user approves Whop’s app in Square. Use `paypal` to let Whop read the history of the account’s PayPal business account: pass `account_id`, and the user approves Whop in PayPal. A `paypal` connection needs a user credential. `stripe`, `square` and `paypal` require the `payout:account:update` scope instead of `social_account:create`. Use `slack` to connect the authenticated user's Slack account to the account: pass `account_id`.
public enum ConnectExternalAccountsRequestPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case tiktok
    case linkedin
    case youtube
    case x
    case quickbooks
    case stripe
    case square
    case paypal
    case slack
}