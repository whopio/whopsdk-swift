import Foundation

/// How each value is compared with the claim. `exact` requires the same string. `wildcard` lets `*` match any run of characters and `?` one character, and `\` escapes the next character.
public enum UpdateOidcTrustsRequestClaimConditionsItemMatch: String, Codable, Hashable, CaseIterable, Sendable {
    case exact
    case wildcard
}