import Foundation

#if canImport(Glibc)
    import Glibc
#elseif canImport(Darwin)
    import Darwin
#endif

/// A real HTTP/1.1 server on 127.0.0.1 for the live runtime's tests: each connection's request head
/// is recorded and handed, with the connection, to `respond` on a thread of its own.
final class LocalEventServer: @unchecked Sendable {
    final class Connection: @unchecked Sendable {
        let head: String
        private let socket: Int32

        fileprivate init(socket: Int32, head: String) {
            self.socket = socket
            self.head = head
        }

        /// Answers with an event stream; with `preferenceApplied`, as a server that honors that preference answers.
        func startEventStream(preferenceApplied: String? = nil) {
            let applied = preferenceApplied.map { "Preference-Applied: \($0)\r\nVary: Prefer\r\n" } ?? ""
            write("HTTP/1.1 200 OK\r\nContent-Type: text/event-stream\r\nCache-Control: no-cache\r\n\(applied)Transfer-Encoding: chunked\r\n\r\n")
        }

        func send(_ text: String) {
            let bytes = Array(text.utf8)
            write(String(bytes.count, radix: 16) + "\r\n" + text + "\r\n")
        }

        func endStream() {
            write("0\r\n\r\n")
        }

        func respond(status: Int, location: String) {
            write("HTTP/1.1 \(status) Found\r\nLocation: \(location)\r\nContent-Length: 0\r\nConnection: close\r\n\r\n")
        }

        func respond(status: Int, contentType: String, body: String) {
            let length = body.utf8.count
            write("HTTP/1.1 \(status) Status\r\nContent-Type: \(contentType)\r\nContent-Length: \(length)\r\nConnection: close\r\n\r\n\(body)")
        }

        /// Blocks until the client closes the connection, or `timeout` seconds pass; returns whether it closed.
        func waitForClientToClose(timeout: TimeInterval) -> Bool {
            let deadline = Date().addingTimeInterval(timeout)
            var buffer = [UInt8](repeating: 0, count: 1024)
            while Date() < deadline {
                var descriptor = pollfd(fd: socket, events: Int16(POLLIN), revents: 0)
                let ready = poll(&descriptor, 1, 50)
                if ready < 0 { return true }
                if ready == 0 { continue }
                let read = recv(socket, &buffer, buffer.count, 0)
                if read <= 0 { return true }
            }
            return false
        }

        fileprivate func write(_ text: String) {
            var bytes = Array(text.utf8)
            var offset = 0
            while offset < bytes.count {
                let written = bytes.withUnsafeMutableBytes { buffer in
                    LocalEventServer.sendBytes(socket, buffer.baseAddress! + offset, buffer.count - offset)
                }
                if written <= 0 { return }
                offset += written
            }
        }

        fileprivate func finish() {
            _ = shutdown(socket, Int32(SHUT_RDWR))
            _ = LocalEventServer.closeSocket(socket)
        }
    }

    let port: UInt16
    private let listener: Int32
    private let respond: @Sendable (Connection) -> Void
    private let lock = NSLock()
    private var heads: [String] = []
    private var stopped = false

    init(respond: @escaping @Sendable (Connection) -> Void) throws {
        self.respond = respond
        let listener = Self.makeSocket()
        guard listener >= 0 else { throw POSIXError(.EIO) }
        var reuse: Int32 = 1
        _ = setsockopt(listener, SOL_SOCKET, SO_REUSEADDR, &reuse, socklen_t(MemoryLayout<Int32>.size))
        var address = Self.loopback(port: 0)
        let bound = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { bind(listener, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) }
        }
        guard bound == 0, listen(listener, 16) == 0 else {
            _ = Self.closeSocket(listener)
            throw POSIXError(.EADDRINUSE)
        }
        var length = socklen_t(MemoryLayout<sockaddr_in>.size)
        _ = withUnsafeMutablePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { getsockname(listener, $0, &length) }
        }
        self.listener = listener
        port = UInt16(bigEndian: address.sin_port)
        let thread = Thread { [self] in acceptConnections() }
        thread.start()
    }

    var baseURL: String {
        "http://127.0.0.1:\(port)"
    }

    var requestHeads: [String] {
        lock.lock()
        defer { lock.unlock() }
        return heads
    }

    /// Stops accepting connections; the accepting thread closes the listening socket as it ends, so
    /// no descriptor is closed while another thread may still use it.
    func stop() {
        lock.lock()
        stopped = true
        lock.unlock()
    }

    private var isStopped: Bool {
        lock.lock()
        defer { lock.unlock() }
        return stopped
    }

    private func acceptConnections() {
        defer { _ = Self.closeSocket(listener) }
        while !isStopped {
            var descriptor = pollfd(fd: listener, events: Int16(POLLIN), revents: 0)
            guard poll(&descriptor, 1, 20) > 0 else { continue }
            let socket = accept(listener, nil, nil)
            guard socket >= 0 else { continue }
            #if canImport(Darwin)
                var noSigPipe: Int32 = 1
                _ = setsockopt(socket, SOL_SOCKET, SO_NOSIGPIPE, &noSigPipe, socklen_t(MemoryLayout<Int32>.size))
            #endif
            let thread = Thread { [self] in serve(socket) }
            thread.start()
        }
    }

    private func serve(_ socket: Int32) {
        var head = [UInt8]()
        var buffer = [UInt8](repeating: 0, count: 4096)
        while !head.ends(with: Array("\r\n\r\n".utf8)) {
            let read = recv(socket, &buffer, buffer.count, 0)
            guard read > 0 else {
                _ = Self.closeSocket(socket)
                return
            }
            head.append(contentsOf: buffer[0 ..< read])
        }
        let connection = Connection(socket: socket, head: String(decoding: head, as: UTF8.self))
        lock.lock()
        heads.append(connection.head)
        lock.unlock()
        respond(connection)
        connection.finish()
    }

    fileprivate static func sendBytes(_ socket: Int32, _ bytes: UnsafeMutableRawPointer, _ count: Int) -> Int {
        #if canImport(Glibc)
            return Glibc.send(socket, bytes, count, Int32(MSG_NOSIGNAL))
        #else
            return Darwin.send(socket, bytes, count, 0)
        #endif
    }

    static func closeSocket(_ socket: Int32) -> Int32 {
        #if canImport(Glibc)
            return Glibc.close(socket)
        #else
            return Darwin.close(socket)
        #endif
    }
}

/// `openssl s_server` on 127.0.0.1 with a self-signed certificate, which no client trusts.
final class LocalTLSServer {
    let port: UInt16
    private let process: Process
    private let directory: URL

    init() throws {
        directory = FileManager.default.temporaryDirectory.appendingPathComponent("live-tls-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let key = directory.appendingPathComponent("key.pem").path
        let certificate = directory.appendingPathComponent("certificate.pem").path
        let generate = Self.openssl(["req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", key, "-out", certificate, "-days", "2", "-subj", "/CN=127.0.0.1"])
        try generate.run()
        guard Self.exits(generate, within: 30), generate.terminationStatus == 0 else { throw POSIXError(.EIO) }
        port = try LocalEventServer.freePort()
        process = Self.openssl(["s_server", "-accept", "\(port)", "-cert", certificate, "-key", key, "-www", "-quiet"])
        try process.run()
        let deadline = Date().addingTimeInterval(10)
        while !LocalEventServer.accepts(port: port) {
            guard Date() < deadline else { throw POSIXError(.ETIMEDOUT) }
            Thread.sleep(forTimeInterval: 0.02)
        }
    }

    /// Kills the server. Waits for it by polling: Linux Foundation's `waitUntilExit` can block a
    /// test's thread for good.
    func stop() {
        _ = kill(process.processIdentifier, SIGKILL)
        _ = Self.exits(process, within: 5)
        try? FileManager.default.removeItem(at: directory)
    }

    private static func exits(_ process: Process, within seconds: TimeInterval) -> Bool {
        let deadline = Date().addingTimeInterval(seconds)
        while process.isRunning {
            guard Date() < deadline else { return false }
            Thread.sleep(forTimeInterval: 0.01)
        }
        return true
    }

    private static func openssl(_ arguments: [String]) -> Process {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/env")
        process.arguments = ["openssl"] + arguments
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        return process
    }
}

extension LocalEventServer {
    static func freePort() throws -> UInt16 {
        let socket = Self.makeSocket()
        defer { _ = closeSocket(socket) }
        var address = loopback(port: 0)
        let bound = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { bind(socket, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) }
        }
        guard bound == 0 else { throw POSIXError(.EADDRINUSE) }
        var length = socklen_t(MemoryLayout<sockaddr_in>.size)
        _ = withUnsafeMutablePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { getsockname(socket, $0, &length) }
        }
        return UInt16(bigEndian: address.sin_port)
    }

    static func accepts(port: UInt16) -> Bool {
        let socket = makeSocket()
        defer { _ = closeSocket(socket) }
        var address = loopback(port: port)
        return withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { connect(socket, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) }
        } == 0
    }

    static func makeSocket() -> Int32 {
        #if canImport(Glibc)
            return Glibc.socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
        #else
            return Darwin.socket(AF_INET, SOCK_STREAM, 0)
        #endif
    }

    static func loopback(port: UInt16) -> sockaddr_in {
        var address = sockaddr_in()
        #if canImport(Darwin)
            address.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        #endif
        address.sin_family = sa_family_t(AF_INET)
        address.sin_port = port.bigEndian
        address.sin_addr.s_addr = inet_addr("127.0.0.1")
        return address
    }
}

private extension Array where Element == UInt8 {
    func ends(with suffix: [UInt8]) -> Bool {
        count >= suffix.count && Array(self[(count - suffix.count)...]) == suffix
    }
}
