import Foundation

/// How `value` is compared with the token's `sub`. `exact` requires the same string. `wildcard` lets `*` match any run of characters and `?` one character, and `\` escapes the next character.
public enum CreateOidcTrustsRequestSubjectPatternsItemMatch: String, Codable, Hashable, CaseIterable, Sendable {
    case exact
    case wildcard
}