import Foundation

/// What kind of change the action makes. New values can be added, so skip an action whose type you do not know.
public enum RecommendedActionType: String, Codable, Hashable, CaseIterable, Sendable {
    case createMessageAutomation = "create_message_automation"
    case createEmailAutomation = "create_email_automation"
    case sendMessageBlast = "send_message_blast"
    case sendEmailBlast = "send_email_blast"
    case optimizeMessageAutomation = "optimize_message_automation"
    case optimizeEmailAutomation = "optimize_email_automation"
    case recoverFailedRenewals = "recover_failed_renewals"
    case convertTrials = "convert_trials"
    case saveCancellingMembers = "save_cancelling_members"
    case crossSellAfterFirstPurchase = "cross_sell_after_first_purchase"
    case nurtureCapturedLeads = "nurture_captured_leads"
    case improveLandingPage = "improve_landing_page"
    case fixBrokenWebsite = "fix_broken_website"
    case improveSeo = "improve_seo"
    case improveSiteSpeed = "improve_site_speed"
    case createWebsite = "create_website"
    case addSeasonalCampaign = "add_seasonal_campaign"
    case addOrderBump = "add_order_bump"
    case addLeadCapture = "add_lead_capture"
    case addCompetitorComparison = "add_competitor_comparison"
    case optimizeCheckout = "optimize_checkout"
    case addPaymentMethod = "add_payment_method"
    case makeCheckoutOnbrand = "make_checkout_onbrand"
    case createAndLaunchAdCampaign = "create_and_launch_ad_campaign"
}