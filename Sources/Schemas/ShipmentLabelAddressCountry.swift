import Foundation

/// The two-letter country code. Only `US` is supported.
public enum ShipmentLabelAddressCountry: String, Codable, Hashable, CaseIterable, Sendable {
    case us = "US"
}