import Foundation

/// Unit for length, width, and height.
public enum CreateProductsRequestDimensionsUnit: String, Codable, Hashable, CaseIterable, Sendable {
    case mm
    case cm
    case m
    case `in`
    case ft
}