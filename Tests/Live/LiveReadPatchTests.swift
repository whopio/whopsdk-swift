import Foundation
import Testing
@testable import WhopSDK

private func patched(_ document: String, _ operations: String) throws -> JSONValue {
    try JSONPatch.apply(liveJSON(operations), to: liveJSON(document))
}

struct LiveReadPatchTests {
    @Test(
        "RFC 6902, Appendix A: a patch that applies",
        arguments: [
            ("A.1 adds an object member", #"{"foo":"bar"}"#, #"[{"op":"add","path":"/baz","value":"qux"}]"#, #"{"baz":"qux","foo":"bar"}"#),
            ("A.2 adds an array element", #"{"foo":["bar","baz"]}"#, #"[{"op":"add","path":"/foo/1","value":"qux"}]"#, #"{"foo":["bar","qux","baz"]}"#),
            ("A.3 removes an object member", #"{"baz":"qux","foo":"bar"}"#, #"[{"op":"remove","path":"/baz"}]"#, #"{"foo":"bar"}"#),
            ("A.4 removes an array element", #"{"foo":["bar","qux","baz"]}"#, #"[{"op":"remove","path":"/foo/1"}]"#, #"{"foo":["bar","baz"]}"#),
            ("A.5 replaces a value", #"{"baz":"qux","foo":"bar"}"#, #"[{"op":"replace","path":"/baz","value":"boo"}]"#, #"{"baz":"boo","foo":"bar"}"#),
            (
                "A.6 moves a value",
                #"{"foo":{"bar":"baz","waldo":"fred"},"qux":{"corge":"grault"}}"#,
                #"[{"op":"move","from":"/foo/waldo","path":"/qux/thud"}]"#,
                #"{"foo":{"bar":"baz"},"qux":{"corge":"grault","thud":"fred"}}"#
            ),
            (
                "A.7 moves an array element",
                #"{"foo":["all","grass","cows","eat"]}"#,
                #"[{"op":"move","from":"/foo/1","path":"/foo/3"}]"#,
                #"{"foo":["all","cows","eat","grass"]}"#
            ),
            (
                "A.8 passes a test",
                #"{"baz":"qux","foo":["a",2,"c"]}"#,
                #"[{"op":"test","path":"/baz","value":"qux"},{"op":"test","path":"/foo/1","value":2}]"#,
                #"{"baz":"qux","foo":["a",2,"c"]}"#
            ),
            ("A.10 adds a nested member object", #"{"foo":"bar"}"#, #"[{"op":"add","path":"/child","value":{"grandchild":{}}}]"#, #"{"foo":"bar","child":{"grandchild":{}}}"#),
            ("A.11 ignores unrecognized members of an operation", #"{"foo":"bar"}"#, #"[{"op":"add","path":"/baz","value":"qux","xyz":123}]"#, #"{"foo":"bar","baz":"qux"}"#),
            ("A.14 unescapes ~01 as ~1", #"{"/":9,"~1":10}"#, #"[{"op":"test","path":"/~01","value":10}]"#, #"{"/":9,"~1":10}"#),
            ("A.16 appends an array value", #"{"foo":["bar"]}"#, #"[{"op":"add","path":"/foo/-","value":["abc","def"]}]"#, #"{"foo":["bar",["abc","def"]]}"#),
            ("moves a value onto itself", #"{"a":1}"#, #"[{"op":"move","from":"/a","path":"/a"}]"#, #"{"a":1}"#),
            ("adds a member named __proto__ as any other", "{}", #"[{"op":"add","path":"/__proto__","value":{"polluted":true}}]"#, #"{"__proto__":{"polluted":true}}"#),
        ]
    )
    func applies(name _: String, document: String, operations: String, expected: String) throws {
        #expect(try patched(document, operations) == liveJSON(expected))
    }

    @Test(
        "RFC 6902, Appendix A: a patch that does not apply",
        arguments: [
            ("A.9 fails a test", #"{"baz":"qux"}"#, #"[{"op":"test","path":"/baz","value":"bar"}]"#),
            ("A.12 adds to a member that does not exist", #"{"foo":"bar"}"#, #"[{"op":"add","path":"/baz/bat","value":"qux"}]"#),
            ("A.15 compares a string with a number", #"{"/":9,"~1":10}"#, #"[{"op":"test","path":"/~01","value":"10"}]"#),
        ]
    )
    func fails(name _: String, document: String, operations: String) {
        #expect(throws: JSONPatchError.self) { try patched(document, operations) }
    }

    @Test("copies a value, so changing the copy leaves the original")
    func copy() throws {
        let answer = try patched(
            #"{"a":{"b":[1]}}"#,
            #"[{"op":"copy","from":"/a","path":"/c"},{"op":"add","path":"/c/b/-","value":2}]"#
        )

        #expect(try answer == liveJSON(#"{"a":{"b":[1]},"c":{"b":[1,2]}}"#))
    }

    @Test("replaces and adds at the whole document")
    func wholeDocument() throws {
        #expect(try patched(#"{"a":1}"#, #"[{"op":"replace","path":"","value":{"b":2}}]"#) == liveJSON(#"{"b":2}"#))
        #expect(try patched(#"{"a":1}"#, #"[{"op":"add","path":"","value":[1]}]"#) == liveJSON("[1]"))
    }

    @Test("rolls a window, removing the first point, changing one and appending another, as one patch, and leaves the answer it patched as it was")
    func rollingWindow() throws {
        let document = try liveJSON(
            #"{"data":{"points":[{"day":1,"value":10},{"day":2,"value":20},{"day":3,"value":30},{"day":4,"value":40}],"total":100},"meta":{"currency":"usd"}}"#
        )

        let answer = try JSONPatch.apply(
            liveJSON(
                #"""
                [
                  {"op":"remove","path":"/data/points/0"},
                  {"op":"replace","path":"/data/points/2/value","value":45},
                  {"op":"add","path":"/data/points/-","value":{"day":5,"value":50}},
                  {"op":"replace","path":"/data/total","value":145}
                ]
                """#
            ),
            to: document
        )

        #expect(try answer == liveJSON(
            #"{"data":{"points":[{"day":2,"value":20},{"day":3,"value":30},{"day":4,"value":45},{"day":5,"value":50}],"total":145},"meta":{"currency":"usd"}}"#
        ))
        #expect(document.objectValue?["data"]?.objectValue?["points"]?.arrayValue?.count == 4)
    }

    @Test("an operation that fails partway names its index, and the answer stays as it was")
    func failsPartway() throws {
        let document = try liveJSON(#"{"a":[1,2]}"#)

        #expect(throws: JSONPatchError("Operation 1: /missing does not exist")) {
            try JSONPatch.apply(liveJSON(#"[{"op":"add","path":"/a/-","value":3},{"op":"remove","path":"/missing"}]"#), to: document)
        }
        #expect(try document == liveJSON(#"{"a":[1,2]}"#))
    }

    @Test("names the value that is not a container when a path goes through one")
    func notAContainer() {
        #expect(throws: JSONPatchError("Operation 0: /a/b is not an object or an array")) {
            try patched(#"{"a":{"b":1}}"#, #"[{"op":"add","path":"/a/b/c","value":2}]"#)
        }
        #expect(throws: JSONPatchError(#"Operation 0: "" is not an object or an array"#)) {
            try patched("1", #"[{"op":"add","path":"/a","value":2}]"#)
        }
    }

    @Test(
        "refuses a patch it cannot apply",
        arguments: [
            ("a patch that is not an array", #"{"op":"add","path":"/a","value":1}"#),
            ("an operation that is not an object", #"["add"]"#),
            ("an unknown operation", #"[{"op":"merge","path":"/a","value":1}]"#),
            ("an add without a value", #"[{"op":"add","path":"/a"}]"#),
            ("a path that is not a JSON Pointer", #"[{"op":"add","path":"a","value":1}]"#),
            ("an index with a leading zero", #"[{"op":"replace","path":"/list/01","value":1}]"#),
            ("an index past the end", #"[{"op":"add","path":"/list/3","value":1}]"#),
            ("a replace of a member that does not exist", #"[{"op":"replace","path":"/missing","value":1}]"#),
            ("removing the whole document", #"[{"op":"remove","path":""}]"#),
            ("moving a value into its own child", #"[{"op":"move","from":"/list","path":"/list/0"}]"#),
            ("moving a missing value onto itself", #"[{"op":"move","from":"/missing","path":"/missing"}]"#),
            ("moving a missing element onto itself", #"[{"op":"move","from":"/list/2","path":"/list/2"}]"#),
            ("a bad escape", #"[{"op":"add","path":"/a~2","value":1}]"#),
        ]
    )
    func refuses(name _: String, operations: String) {
        #expect(throws: JSONPatchError.self) { try patched(#"{"list":[1,2]}"#, operations) }
    }
}
