import Foundation

/// Unit of length, width, and height.
public enum ProductDimensionsUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case mm
    case cm
    case m
    case `in`
    case ft
}