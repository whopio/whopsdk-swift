import Foundation

/// `queryItems(name:)`, which encodes a structured or array query input as repeated keys. Fern's
/// `toString()` joins an array with commas and drops a structured value; the client's request URL
/// is built from these items instead (`sdks/swift/patches.ts` in whop-monorepo), and `toString()`
/// still answers for the scalar cases.
extension QueryParameter {
    func queryItems(name: Swift.String) throws -> [Foundation.URLQueryItem] {
        if case .unknown(let value) = self {
            guard let encodable = value as? any Swift.Encodable else {
                throw WhopSDKError.encodingError(
                    Swift.EncodingError.invalidValue(
                        value,
                        Swift.EncodingError.Context(codingPath: [], debugDescription: "Query parameter \(name) must be Encodable")
                    )
                )
            }
            do {
                let data = try Serde.jsonEncoder.encode(value: EncodableValue(encodable))
                let object = try Foundation.JSONSerialization.jsonObject(with: data, options: [.fragmentsAllowed])
                return try Self.queryItems(value: object, name: name, nested: false)
            } catch {
                throw WhopSDKError.encodingError(error)
            }
        }
        if case .stringArray(let values) = self {
            return values.filter { !$0.isEmpty }.map { Foundation.URLQueryItem(name: name, value: $0) }
        }
        let value = toString()
        return value.isEmpty ? [] : [Foundation.URLQueryItem(name: name, value: value)]
    }

    private static func queryItems(value: Any, name: Swift.String, nested: Swift.Bool) throws -> [Foundation.URLQueryItem] {
        if value is Foundation.NSNull {
            return []
        }
        if let object = value as? [Swift.String: Any] {
            return try object.sorted { $0.key < $1.key }.flatMap { key, value in
                try queryItems(value: value, name: "\(name)[\(key)]", nested: true)
            }
        }
        if let array = value as? [Any] {
            return try array.flatMap { element in
                let childName = nested || element is [Swift.String: Any] || element is [Any] ? "\(name)[]" : name
                return try queryItems(value: element, name: childName, nested: true)
            }
        }
        if let string = value as? Swift.String {
            return string.isEmpty ? [] : [Foundation.URLQueryItem(name: name, value: string)]
        }
        let data = try Foundation.JSONSerialization.data(withJSONObject: value, options: [.fragmentsAllowed, .sortedKeys])
        let scalar = Swift.String(decoding: data, as: UTF8.self)
        return [Foundation.URLQueryItem(name: name, value: scalar)]
    }
}
