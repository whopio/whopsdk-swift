import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif

/// Opens one live read connection on the caller's own session and hands its body over as it
/// arrives. Cancelling the opening task, or the connection, cancels the request.
///
/// On Apple platforms the request is a task of the caller's session with a delegate of its own for
/// the response and body alone, so the session's delegate still decides authentication challenges
/// (certificate pinning among them) and redirects, as it does for every other request. Linux
/// Foundation delivers no callbacks to a task's own delegate, so there the connection runs on a
/// session made from the caller's session configuration, which `LiveReadExchange` allows only when
/// the caller's session has no delegate to bypass.
struct URLSessionLiveReadTransport: @unchecked Sendable {
    let session: Networking.URLSession

    func open(_ request: Networking.URLRequest) async throws -> LiveReadConnection {
        let delegate = LiveReadTaskDelegate()
        #if canImport(FoundationNetworking)
            let configuration = (session.configuration.copy() as? Networking.URLSessionConfiguration) ?? session.configuration
            let streaming = Networking.URLSession(configuration: configuration, delegate: delegate, delegateQueue: nil)
            delegate.ownsSession = true
            let task = streaming.dataTask(with: request)
        #else
            let task = session.dataTask(with: request)
            task.delegate = delegate
        #endif
        return try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { opening in
                delegate.start(task, opening: opening)
            }
        } onCancel: {
            task.cancel()
        }
    }
}

private final class LiveReadTaskDelegate: NSObject, URLSessionDataDelegate, @unchecked Sendable {
    private let lock = NSLock()
    private var opening: CheckedContinuation<LiveReadConnection, any Error>?
    private var chunks: AsyncThrowingStream<Data, any Error>.Continuation?
    // A task cancelled before `start` (its caller already cancelled) can complete before there is an
    // opening to resume; `start` then resumes it with that completion.
    private var completedBeforeStart: (any Error)?
    var ownsSession = false

    func start(_ task: URLSessionDataTask, opening: CheckedContinuation<LiveReadConnection, any Error>) {
        lock.lock()
        if let completed = completedBeforeStart {
            lock.unlock()
            opening.resume(throwing: completed)
            return
        }
        self.opening = opening
        lock.unlock()
        task.resume()
    }

    func urlSession(
        _: Networking.URLSession,
        dataTask: URLSessionDataTask,
        didReceive response: URLResponse,
        completionHandler: @escaping (Networking.URLSession.ResponseDisposition) -> Void
    ) {
        guard let http = response as? Networking.HTTPURLResponse else {
            completionHandler(.cancel)
            return
        }
        var headers: [String: String] = [:]
        for case let (key as String, value as String) in http.allHeaderFields {
            headers[key] = value
        }
        var made: AsyncThrowingStream<Data, any Error>.Continuation?
        let stream = AsyncThrowingStream<Data, any Error> { made = $0 }
        guard let continuation = made else {
            completionHandler(.cancel)
            return
        }
        continuation.onTermination = { _ in dataTask.cancel() }
        lock.lock()
        chunks = continuation
        let opening = self.opening
        self.opening = nil
        lock.unlock()
        completionHandler(.allow)
        opening?.resume(
            returning: LiveReadConnection(status: http.statusCode, headers: headers, chunks: stream, cancel: { continuation.finish() })
        )
    }

    func urlSession(_: Networking.URLSession, dataTask _: URLSessionDataTask, didReceive data: Data) {
        lock.lock()
        let chunks = self.chunks
        lock.unlock()
        chunks?.yield(data)
    }

    func urlSession(_ session: Networking.URLSession, task _: URLSessionTask, didCompleteWithError error: (any Error)?) {
        if ownsSession {
            session.finishTasksAndInvalidate()
        }
        lock.lock()
        let opening = self.opening
        let chunks = self.chunks
        self.opening = nil
        self.chunks = nil
        if opening == nil, chunks == nil {
            completedBeforeStart = error ?? URLError(.cancelled)
        }
        lock.unlock()
        opening?.resume(throwing: error ?? URLError(.badServerResponse))
        chunks?.finish(throwing: error)
    }
}
