import Foundation

/// What the pipeline's fixes add to Fern's HTTP client. The patches (`sdks/swift/patches.ts` in
/// whop-monorepo) point the client's own lines at these. The client keeps everything it holds
/// private, so each takes what it needs as an argument.
enum WhopRequest {
    static let apiVersionDateHeader = "Api-Version-Date"

    /// The newest Api-Version-Date this SDK was generated against.
    ///
    /// Read off a generated enum rather than written down, so a regeneration carries it
    /// forward on its own and it can never drift from the models in the same tree.
    /// Server or key defaults can otherwise select a contract that differs from these models.
    static let generatedAgainstApiVersionDate: Swift.String? =
        ApiKeyApiVersionDate.allCases.last?.rawValue

    static let platformHeaders: [Swift.String: Swift.String] = [
        "User-Agent": "WhopSDK/\(sdkVersion) (Swift)",
        "X-Fern-Language": "Swift",
        "X-Fern-SDK-Name": "WhopSDK",
        "X-Fern-SDK-Version": sdkVersion,
    ]

    /// A request's headers under lowercased names. The client writes each source in turn through
    /// the subscript (its content type, its credentials, the endpoint's headers, the request
    /// options'), so a later one replaces an earlier one whatever case either was written in.
    struct Headers {
        private(set) var fields: [Swift.String: Swift.String] = [:]

        subscript(name: Swift.String) -> Swift.String? {
            get { fields[name.lowercased()] }
            set { fields[name.lowercased()] = newValue }
        }
    }

    /// The headers a request starts from: the platform's, the Api-Version-Date this SDK was
    /// generated against (fern-swift-sdk hardcodes nil for the spec's default), then the client's own.
    static func headers(over clientHeaders: [Swift.String: Swift.String]?) -> Headers {
        var headers = Headers()
        for (name, value) in platformHeaders {
            headers[name] = value
        }
        if let generatedAgainst = generatedAgainstApiVersionDate {
            headers[apiVersionDateHeader] = generatedAgainst
        }
        for (name, value) in clientHeaders ?? [:] {
            headers[name] = value
        }
        return headers
    }

    /// A request's query parameters in key order, a structured or array value as repeated keys.
    static func queryItems(_ parameters: [Swift.String: QueryParameter?]) throws -> [Foundation.URLQueryItem] {
        try parameters.sorted { $0.key < $1.key }.flatMap { key, value -> [Foundation.URLQueryItem] in
            guard let unwrapped = value else { return [] }
            return try unwrapped.queryItems(name: key)
        }
    }

    /// Cancellation is the caller's own decision, so the client never retries it and it always
    /// leaves as `WhopSDKError`. Without that it escapes as `URLError.cancelled` wrapped in
    /// `.networkError` on the last attempt and as a bare `CancellationError` out of the retry sleep
    /// on every earlier one, so what a caller catches depends on `maxRetries`.
    static func isCancellation(_ error: Swift.Error) -> Swift.Bool {
        if error is _Concurrency.CancellationError {
            return true
        }
        if let urlError = error as? Foundation.URLError, urlError.code == .cancelled {
            return true
        }
        return false
    }

    static func sleepBetweenRetries(seconds: Foundation.TimeInterval) async throws {
        do {
            try await _Concurrency.Task.sleep(nanoseconds: Swift.UInt64(seconds * 1_000_000_000))
        } catch {
            throw WhopSDKError.networkError(error)
        }
    }
}
