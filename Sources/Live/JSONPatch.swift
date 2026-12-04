import Foundation

/// JSON Patch (RFC 6902) for live reads: a `stream.patch` event's operations applied to the answer the
/// stream holds. Every operation is supported: add, remove, replace, move, copy and test.
///
/// `JSONValue` is a value, so the answer a patch is applied to never changes: the patched answer is a
/// new value, and a patch that cannot be applied (a path that does not exist, a failed `test`, an
/// operation that is not one of the six) throws `JSONPatchError` and leaves nothing half applied.
enum JSONPatch {
    /// `document` with `operations` applied in order.
    static func apply(_ operations: JSONValue, to document: JSONValue) throws -> JSONValue {
        guard case let .array(operations) = operations else { throw JSONPatchError("A patch is an array of operations") }
        var document = document
        for (index, operation) in operations.enumerated() {
            do {
                try apply(operation, to: &document)
            } catch let error as JSONPatchError {
                throw JSONPatchError("Operation \(index): \(error.message)")
            }
        }
        return document
    }

    private static func apply(_ operation: JSONValue, to document: inout JSONValue) throws {
        guard case let .object(members) = operation else { throw JSONPatchError("An operation is an object") }
        let target = try pointer(members["path"], "path")
        switch members["op"] {
        case .string("add"):
            try add(required(members), at: target, in: &document)
        case .string("remove"):
            _ = try remove(at: target, in: &document)
        case .string("replace"):
            try replace(at: target, with: required(members), in: &document)
        case .string("move"):
            let source = try pointer(members["from"], "from")
            if source.count < target.count, isPrefix(source, of: target) {
                throw JSONPatchError("A value cannot move into one of its own children")
            }
            guard source != target else {
                _ = try value(at: source, in: document)
                return
            }
            let moved = try remove(at: source, in: &document)
            try add(moved, at: target, in: &document)
        case .string("copy"):
            let copied = try value(at: pointer(members["from"], "from"), in: document)
            try add(copied, at: target, in: &document)
        case .string("test"):
            guard try value(at: target, in: document) == required(members) else {
                throw JSONPatchError("The value at \(members["path"]?.stringValue ?? "") is not the one the test expects")
            }
        case let .string(op):
            throw JSONPatchError("\"\(op)\" is not an operation")
        default:
            throw JSONPatchError("The operation's op is not a string")
        }
    }

    private static func value(at tokens: [String], in document: JSONValue) throws -> JSONValue {
        var node = document
        for token in tokens {
            switch node {
            case let .array(items):
                node = try items[existingIndex(items, token)]
            case let .object(members):
                guard let member = members[token] else { throw JSONPatchError("\(format(tokens)) does not exist") }
                node = member
            default:
                throw JSONPatchError("\(format(tokens)) does not exist")
            }
        }
        return node
    }

    private static func add(_ value: JSONValue, at tokens: [String], in document: inout JSONValue) throws {
        guard !tokens.isEmpty else {
            document = value
            return
        }
        try withParent(of: tokens, in: &document) { parent, key in
            switch parent {
            case var .array(items):
                let index = try insertionIndex(items, key)
                parent = .null
                items.insert(value, at: index)
                parent = .array(items)
            case var .object(members):
                parent = .null
                members[key] = value
                parent = .object(members)
            default:
                throw notAContainer(tokens.dropLast())
            }
        }
    }

    private static func remove(at tokens: [String], in document: inout JSONValue) throws -> JSONValue {
        guard !tokens.isEmpty else { throw JSONPatchError("The whole document cannot be removed") }
        return try withParent(of: tokens, in: &document) { parent, key in
            switch parent {
            case var .array(items):
                let index = try existingIndex(items, key)
                parent = .null
                defer { parent = .array(items) }
                return items.remove(at: index)
            case var .object(members):
                guard let removed = members[key] else { throw JSONPatchError("\(format(tokens)) does not exist") }
                parent = .null
                members[key] = nil
                parent = .object(members)
                return removed
            default:
                throw notAContainer(tokens.dropLast())
            }
        }
    }

    private static func replace(at tokens: [String], with value: JSONValue, in document: inout JSONValue) throws {
        guard !tokens.isEmpty else {
            document = value
            return
        }
        try withParent(of: tokens, in: &document) { parent, key in
            switch parent {
            case var .array(items):
                let index = try existingIndex(items, key)
                parent = .null
                items[index] = value
                parent = .array(items)
            case var .object(members):
                guard members[key] != nil else { throw JSONPatchError("\(format(tokens)) does not exist") }
                parent = .null
                members[key] = value
                parent = .object(members)
            default:
                throw notAContainer(tokens.dropLast())
            }
        }
    }

    /// Calls `change` with the object or array that holds `tokens`' last token, and that token. Each
    /// container on the way is taken out of its parent while it changes, so a container only this patch
    /// holds changes in place and one the answer before it shares is copied once.
    private static func withParent<Result>(
        of tokens: [String],
        in document: inout JSONValue,
        _ change: (inout JSONValue, String) throws -> Result
    ) throws -> Result {
        try descend(&document, tokens: tokens, depth: 0, change)
    }

    private static func descend<Result>(
        _ node: inout JSONValue,
        tokens: [String],
        depth: Int,
        _ change: (inout JSONValue, String) throws -> Result
    ) throws -> Result {
        let token = tokens[depth]
        switch node {
        case _ where depth == tokens.count - 1 && isContainer(node):
            return try change(&node, token)
        case var .array(items):
            let index = try existingIndex(items, token)
            node = .null
            defer { node = .array(items) }
            return try descend(&items[index], tokens: tokens, depth: depth + 1, change)
        case var .object(members):
            guard members[token] != nil else { throw JSONPatchError("\(format(tokens[...depth])) does not exist") }
            node = .null
            defer { node = .object(members) }
            return try descend(&members[token]!, tokens: tokens, depth: depth + 1, change)
        default:
            throw notAContainer(tokens[..<depth])
        }
    }

    private static func isContainer(_ node: JSONValue) -> Bool {
        switch node {
        case .array, .object: return true
        default: return false
        }
    }

    private static func notAContainer(_ tokens: ArraySlice<String>) -> JSONPatchError {
        JSONPatchError("\(format(tokens)) is not an object or an array")
    }

    private static func required(_ operation: [String: JSONValue]) throws -> JSONValue {
        guard let value = operation["value"] else { throw JSONPatchError("The operation has no value") }
        return value
    }

    /// A JSON Pointer (RFC 6901) as its reference tokens: "" is the whole document.
    private static func pointer(_ value: JSONValue?, _ member: String) throws -> [String] {
        guard case let .string(text)? = value else { throw JSONPatchError("The operation's \(member) is not a JSON Pointer") }
        if text.isEmpty { return [] }
        guard text.hasPrefix("/") else { throw JSONPatchError("\(text) is not a JSON Pointer") }
        return try text.dropFirst().split(separator: "/", omittingEmptySubsequences: false).map { token in
            let characters = Array(token)
            for (index, character) in characters.enumerated() where character == "~" {
                guard index + 1 < characters.count, characters[index + 1] == "0" || characters[index + 1] == "1" else {
                    throw JSONPatchError("\(text) has an escape that is neither ~0 nor ~1")
                }
            }
            return token.replacingOccurrences(of: "~1", with: "/").replacingOccurrences(of: "~0", with: "~")
        }
    }

    private static func isPrefix(_ prefix: [String], of tokens: [String]) -> Bool {
        prefix.count <= tokens.count && zip(prefix, tokens).allSatisfy { $0 == $1 }
    }

    private static func format(_ tokens: some Collection<String>) -> String {
        let pointer = tokens.map { "/" + $0.replacingOccurrences(of: "~", with: "~0").replacingOccurrences(of: "/", with: "~1") }.joined()
        return pointer.isEmpty ? #""""# : pointer
    }

    private static func existingIndex(_ items: [JSONValue], _ token: String) throws -> Int {
        let index = try arrayIndex(token)
        guard index < items.count else { throw JSONPatchError("Index \(token) is past the array's end") }
        return index
    }

    private static func insertionIndex(_ items: [JSONValue], _ token: String) throws -> Int {
        if token == "-" { return items.count }
        let index = try arrayIndex(token)
        guard index <= items.count else { throw JSONPatchError("Index \(token) is past the array's end") }
        return index
    }

    /// `0`, or digits without a leading zero; a number past `Int.max` is past any array's end.
    private static func arrayIndex(_ token: String) throws -> Int {
        guard
            let first = token.utf8.first,
            token.utf8.allSatisfy({ (UInt8(ascii: "0") ... UInt8(ascii: "9")).contains($0) }),
            first != UInt8(ascii: "0") || token.utf8.count == 1
        else { throw JSONPatchError("\"\(token)\" is not an array index") }
        return Int(token) ?? .max
    }
}

/// Why a patch could not be applied.
struct JSONPatchError: Error, Equatable, CustomStringConvertible {
    let message: String

    init(_ message: String) {
        self.message = message
    }

    var description: String {
        message
    }
}
