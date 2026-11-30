#!/usr/bin/env bash
# whopsdk-swift's release build, which the release workflow's build job runs in the swift:6.1-noble
# container with VERSION and TAG once the plan finds a version to release. The tag is the
# publication, so this proves what it will publish: the CI passes, and a package depending on the
# version through SwiftPM resolves and links this tree. It leaves nothing to upload.
set -euo pipefail
cd "$(dirname "$0")/.."

# Trust the workspace checkout.
git config --global --add safe.directory "$GITHUB_WORKSPACE"

# CI, as ci.yml runs it.
bash Scripts/ci.sh

# Resolve the package the way SwiftPM will, from its tag.
(
rm -rf /tmp/whopsdk-swift /tmp/consumer
git clone --quiet --no-hardlinks "$GITHUB_WORKSPACE" /tmp/whopsdk-swift
git config --global --add safe.directory /tmp/whopsdk-swift
git -C /tmp/whopsdk-swift remote remove origin
git -C /tmp/whopsdk-swift checkout --quiet -- .
git -C /tmp/whopsdk-swift tag "$TAG"

mkdir -p /tmp/consumer/Sources/Consumer
cat > /tmp/consumer/Sources/Consumer/main.swift <<'SWIFT'
import WhopSDK
print(sdkVersion)
SWIFT

cat > /tmp/consumer/Package.swift <<SWIFT
// swift-tools-version: 5.7
import PackageDescription
let package = Package(
    name: "Consumer",
    dependencies: [
        .package(url: "/tmp/whopsdk-swift", from: "${VERSION}")
    ],
    targets: [
        .executableTarget(
            name: "Consumer",
            dependencies: [.product(name: "WhopSDK", package: "whopsdk-swift")],
            path: "Sources/Consumer"
        )
    ]
)
SWIFT

cd /tmp/consumer
swift package resolve
resolved=$(swift run Consumer | tail -1)
echo "the consumer resolved the tag and the SDK reports: ${resolved}"
if [ "$resolved" != "$VERSION" ]; then
  echo "::error::a package depending on tag ${TAG} links an SDK that reports ${resolved}."
  exit 1
fi
)
