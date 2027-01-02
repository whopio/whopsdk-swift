import Foundation

public struct AccountPaymentControls: Codable, Hashable, Sendable {
    /// Highest amount a buyer can pay in one purchase at this account. A purchase in another currency is converted to USD and checked against it. Bank wire and ACH push payments can go above it. The account cannot change it itself. `null` when unavailable.
    public let checkoutLimit: Nullable<Money>
    /// Automatic refund settings for pre-chargeback dispute alerts.
    public let disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl
    /// Fee charged for each dispute alert in USD. `null` when unavailable.
    public let disputeAlertFeeUsd: Nullable<Double>
    /// The account's dispute insurance. Enroll or leave with `dispute_insurance` on `PATCH /accounts/{id}/preferences`. `null` when dispute insurance is not available to the account.
    public let disputeInsurance: Nullable<AccountDisputeInsurance>
    /// Whether 3-D Secure is forced on every card payment at checkout. The account cannot bypass it while set.
    public let enforce3Ds: Bool
    /// Whether payment health controls explicitly disable financing. This is independent of financing approval in `capabilities.accept_bnpl_payments`.
    public let financingDisabled: Bool
    /// Additional processing fee percentage for high-risk processing.
    public let highRiskProcessingFeePercentage: Double
    public let paymentMethodWarnings: [[String: JSONValue]]
    /// Percentage fee charged when pending, not-yet-settled balance is advanced to fund the account's cards balance, where `2` means 2%. `0` when the account is exempt.
    public let pendingAutoTopupFeePercentage: Double
    /// Additional days payments remain pending before becoming available.
    public let pendingBalanceDelayDays: Int
    /// Reserve currently applied to incoming payment volume.
    public let reserve: AccountReserveControl
    /// Settings for automatic refunds of Resolution Center cases. You can change them with `PATCH /accounts/{id}`.
    public let resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl
    public let restrictedPaymentMethods: [AccountPaymentControlsRestrictedPaymentMethodsItem]
    /// Why pending funds without a settlement date aren't moving yet. `kyc_incomplete`, `pending_information_request`, and `update_payout_profile` are things the merchant can act on. `compliance_review` means a verification the merchant already submitted is being reviewed, so these funds stay pending until it clears. `withdrawals_disabled` means Whop has blocked withdrawals, so these funds cannot become available. `null` when there's no reason to show — still clearing, or held for a reason that isn't named here.
    public let undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>
    /// How the account's balance automatically withdraws. You can change it with `PATCH /accounts/{id}`.
    public let withdrawalSchedule: AccountWithdrawalScheduleControl
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        checkoutLimit: Nullable<Money>,
        disputeAlertAutoRefund: AccountDisputeAlertAutoRefundControl,
        disputeAlertFeeUsd: Nullable<Double>,
        disputeInsurance: Nullable<AccountDisputeInsurance>,
        enforce3Ds: Bool,
        financingDisabled: Bool,
        highRiskProcessingFeePercentage: Double,
        paymentMethodWarnings: [[String: JSONValue]],
        pendingAutoTopupFeePercentage: Double,
        pendingBalanceDelayDays: Int,
        reserve: AccountReserveControl,
        resolutionCenterAutoRefund: AccountResolutionCenterAutoRefundControl,
        restrictedPaymentMethods: [AccountPaymentControlsRestrictedPaymentMethodsItem],
        undatedPendingReason: Nullable<AccountPaymentControlsUndatedPendingReason>,
        withdrawalSchedule: AccountWithdrawalScheduleControl,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.checkoutLimit = checkoutLimit
        self.disputeAlertAutoRefund = disputeAlertAutoRefund
        self.disputeAlertFeeUsd = disputeAlertFeeUsd
        self.disputeInsurance = disputeInsurance
        self.enforce3Ds = enforce3Ds
        self.financingDisabled = financingDisabled
        self.highRiskProcessingFeePercentage = highRiskProcessingFeePercentage
        self.paymentMethodWarnings = paymentMethodWarnings
        self.pendingAutoTopupFeePercentage = pendingAutoTopupFeePercentage
        self.pendingBalanceDelayDays = pendingBalanceDelayDays
        self.reserve = reserve
        self.resolutionCenterAutoRefund = resolutionCenterAutoRefund
        self.restrictedPaymentMethods = restrictedPaymentMethods
        self.undatedPendingReason = undatedPendingReason
        self.withdrawalSchedule = withdrawalSchedule
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.checkoutLimit = try container.decode(Nullable<Money>.self, forKey: .checkoutLimit)
        self.disputeAlertAutoRefund = try container.decode(AccountDisputeAlertAutoRefundControl.self, forKey: .disputeAlertAutoRefund)
        self.disputeAlertFeeUsd = try container.decode(Nullable<Double>.self, forKey: .disputeAlertFeeUsd)
        self.disputeInsurance = try container.decode(Nullable<AccountDisputeInsurance>.self, forKey: .disputeInsurance)
        self.enforce3Ds = try container.decode(Bool.self, forKey: .enforce3Ds)
        self.financingDisabled = try container.decode(Bool.self, forKey: .financingDisabled)
        self.highRiskProcessingFeePercentage = try container.decode(Double.self, forKey: .highRiskProcessingFeePercentage)
        self.paymentMethodWarnings = try container.decode([[String: JSONValue]].self, forKey: .paymentMethodWarnings)
        self.pendingAutoTopupFeePercentage = try container.decode(Double.self, forKey: .pendingAutoTopupFeePercentage)
        self.pendingBalanceDelayDays = try container.decode(Int.self, forKey: .pendingBalanceDelayDays)
        self.reserve = try container.decode(AccountReserveControl.self, forKey: .reserve)
        self.resolutionCenterAutoRefund = try container.decode(AccountResolutionCenterAutoRefundControl.self, forKey: .resolutionCenterAutoRefund)
        self.restrictedPaymentMethods = try container.decode([AccountPaymentControlsRestrictedPaymentMethodsItem].self, forKey: .restrictedPaymentMethods)
        self.undatedPendingReason = try container.decode(Nullable<AccountPaymentControlsUndatedPendingReason>.self, forKey: .undatedPendingReason)
        self.withdrawalSchedule = try container.decode(AccountWithdrawalScheduleControl.self, forKey: .withdrawalSchedule)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.checkoutLimit, forKey: .checkoutLimit)
        try container.encode(self.disputeAlertAutoRefund, forKey: .disputeAlertAutoRefund)
        try container.encode(self.disputeAlertFeeUsd, forKey: .disputeAlertFeeUsd)
        try container.encode(self.disputeInsurance, forKey: .disputeInsurance)
        try container.encode(self.enforce3Ds, forKey: .enforce3Ds)
        try container.encode(self.financingDisabled, forKey: .financingDisabled)
        try container.encode(self.highRiskProcessingFeePercentage, forKey: .highRiskProcessingFeePercentage)
        try container.encode(self.paymentMethodWarnings, forKey: .paymentMethodWarnings)
        try container.encode(self.pendingAutoTopupFeePercentage, forKey: .pendingAutoTopupFeePercentage)
        try container.encode(self.pendingBalanceDelayDays, forKey: .pendingBalanceDelayDays)
        try container.encode(self.reserve, forKey: .reserve)
        try container.encode(self.resolutionCenterAutoRefund, forKey: .resolutionCenterAutoRefund)
        try container.encode(self.restrictedPaymentMethods, forKey: .restrictedPaymentMethods)
        try container.encode(self.undatedPendingReason, forKey: .undatedPendingReason)
        try container.encode(self.withdrawalSchedule, forKey: .withdrawalSchedule)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case checkoutLimit = "checkout_limit"
        case disputeAlertAutoRefund = "dispute_alert_auto_refund"
        case disputeAlertFeeUsd = "dispute_alert_fee_usd"
        case disputeInsurance = "dispute_insurance"
        case enforce3Ds = "enforce_3ds"
        case financingDisabled = "financing_disabled"
        case highRiskProcessingFeePercentage = "high_risk_processing_fee_percentage"
        case paymentMethodWarnings = "payment_method_warnings"
        case pendingAutoTopupFeePercentage = "pending_auto_topup_fee_percentage"
        case pendingBalanceDelayDays = "pending_balance_delay_days"
        case reserve
        case resolutionCenterAutoRefund = "resolution_center_auto_refund"
        case restrictedPaymentMethods = "restricted_payment_methods"
        case undatedPendingReason = "undated_pending_reason"
        case withdrawalSchedule = "withdrawal_schedule"
    }
}