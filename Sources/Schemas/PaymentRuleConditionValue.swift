import Foundation

/// The value to compare against. `risk_score` takes a whole number from 0 to 100, and `amount_in_usd` a number of at least 0. The `in` and `not_in` operators take an array of strings. Other fields take a string. A condition never matches a payment that has no value for its field, even with `neq` or `not_in`. `card_currency_match` compares the issuing bank's currency with the checkout currency, and takes `match` or `mismatch`. It is rolling out to some accounts. It has no value for a wallet such as Apple Pay or when the issuing bank's currency is not known. Most older saved cards have no currency, so it won't match them. `cvv_check` and `avs_check` take the bank's result for a card the buyer types in. `avs_check` is the address verification result for the billing postal code and street address. `PASS` means the detail matched and `FAIL` means it did not match. `UNAVAILABLE` means the bank could not check it and `UNCHECKED` means the bank did not check it. On `avs_check`, `PASS` means every checked part of the address matched and `FAIL` means none matched. `PARTIAL` means the postal code or the street address matched and the other did not. A condition on `FAIL` does not match the other results, so use `in` to match several results.
public enum PaymentRuleConditionValue: Codable, Hashable, Sendable {
    case double(Double)
    case string(String)
    case stringArray([String])

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Double.self) {
            self = .double(value)
        } else if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode([String].self) {
            self = .stringArray(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .double(let value):
            try container.encode(value)
        case .string(let value):
            try container.encode(value)
        case .stringArray(let value):
            try container.encode(value)
        }
    }
}