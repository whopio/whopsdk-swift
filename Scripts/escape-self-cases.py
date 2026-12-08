"""Escapes generated test references to enum cases named after the self keyword.

fern-swift-sdk declares such a case as `case `self``, but its generated tests write `: Enum.self` and
`(Enum.self)`, which Swift reads as the enum's metatype. This rewrites them to `Enum.`self`` in Tests/
before `swift test`; Sources/ is untouched and nothing is committed.
"""

import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parents[1]
enums = []
for path in sorted((root / "Sources").rglob("*.swift")):
    text = path.read_text()
    if not re.search(r"^ *case `self`", text, re.MULTILINE):
        continue
    declared = re.search(r"^public enum ([A-Za-z0-9_]+)", text, re.MULTILINE)
    if declared:
        enums.append(declared[1])

escaped = 0
for enum in enums:
    pattern = re.compile(r"(: |\()" + enum + r"\.self\b")
    for path in sorted((root / "Tests").rglob("*.swift")):
        text = path.read_text()
        rewritten, hits = pattern.subn(rf"\1{enum}.`self`", text)
        if hits:
            path.write_text(rewritten)
            print(f"escaped {hits} reference(s) to {enum}.self in {path.relative_to(root)}")
            escaped += hits

if escaped:
    print(f"::warning::rewrote {escaped} generated test reference(s) that fern-swift-sdk emitted as a metatype instead of an enum case.")
    sys.exit(0)
if not enums:
    print("::notice::no generated enum declares a `self` case, so there is nothing to escape.")
    sys.exit(0)

residual = [
    f"{path.relative_to(root)}: {line.strip()}"
    for enum in enums
    for path in sorted((root / "Tests").rglob("*.swift"))
    for line in path.read_text().splitlines()
    if re.search(enum + r"\.self\b", line)
]
if residual:
    print("::warning::the escape matched nothing, yet Tests still reference these enums' .self; swift test is the verdict:")
    print("\n".join(residual))
    sys.exit(0)
print("::notice::nothing to escape: fern-swift-sdk now emits backticked self cases, so this script can be deleted.")
