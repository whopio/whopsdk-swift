import Foundation

/// The question this answers. Which questions a case asks depends on its `reason` and on earlier answers.
public enum ResolutionCenterCaseAnswerQuestion: String, Codable, Hashable, CaseIterable, Sendable {
    case purchased
    case recognizesPurchase = "recognizes_purchase"
    case complaintKind = "complaint_kind"
    case missingItems = "missing_items"
    case expectedBy = "expected_by"
    case promised
    case promisedLink = "promised_link"
    case receivedInstead = "received_instead"
    case qualityIssue = "quality_issue"
    case contactedMerchant = "contacted_merchant"
    case contactedOn = "contacted_on"
    case merchantReply = "merchant_reply"
    case extra
}