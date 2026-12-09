#!/usr/bin/env bash
# whopsdk-swift's CI, in the swift:6.1-noble container its tests are written against (Linux
# Foundation). .github/workflows/ci.yml runs it, and so does whop-monorepo's SDK pipeline over every
# build it delivers. The compiler's job caps, 2 for the build and 1 for the tests, are for the memory
# of the runner whopsdk-swift's own workflows use; SWIFT_BUILD_JOBS and SWIFT_TEST_JOBS raise them on
# a larger one. Given `repair` it only repairs the generated tests, which must happen before anything
# builds them; the pipeline's strict build, which runs in a job of its own, needs that too.
set -euo pipefail
cd "$(dirname "$0")/.."

part="${1:-all}"
case "$part" in
  all | repair) ;;
  *)
    echo "::error::Scripts/ci.sh runs repair, or all of it given nothing, not $part"
    exit 2
    ;;
esac

# Repairs of proven generator test examples, and enum cases named after the self keyword escaped in
# the generated tests: Tests/ alone, before anything builds them.
repair_tests() {
  python3 Scripts/repair-generated-tests.py
  python3 Scripts/factor-generated-tests.py
  python3 Scripts/escape-self-cases.py
}

echo "Scripts/ci.sh: started at $(date -u +%T)"

# The guards and the test repairs are Python, which the container lacks. apt's update stalled two
# runs for an hour, silently, so each of its requests gets a bounded wait and a few retries, each apt
# command at most 5 minutes, and the update prints what it fetches.
if ! command -v python3 >/dev/null; then
  apt=(timeout 300 apt-get -o Acquire::Retries=3 -o Acquire::http::Timeout=30 -o Acquire::https::Timeout=30)
  echo "Scripts/ci.sh: updating apt's package lists at $(date -u +%T)"
  "${apt[@]}" update -q
  echo "Scripts/ci.sh: installing python3 at $(date -u +%T)"
  "${apt[@]}" install -y --no-install-recommends python3
  echo "Scripts/ci.sh: installed python3 at $(date -u +%T)"
fi
if [ "$part" = repair ]; then
  repair_tests
  exit 0
fi

# The wire fixes survived the delivery: each file still carries its marker. A fix whose code is the
# overlay's has two: the code, and the line of Fern's that calls it.
failures=0
while IFS='|' read -r file marker consequence; do
  [ -n "$file" ] || continue
  if [ ! -f "$file" ]; then
    echo "::error::${file} is gone."
    failures=$((failures + 1))
  elif grep -qF -- "$marker" "$file"; then
    echo "ok: ${file} still carries \"${marker}\""
  else
    echo "::error::${file} no longer carries \"${marker}\": ${consequence}. The fix is whop-monorepo's sdks/swift (patches.ts and overlay/Sources); restore it there."
    failures=$((failures + 1))
  fi
done <<'PATCHES'
Sources/Core/Serde/Serde.swift|outputFormatting = [.sortedKeys]|request bodies go back to being byte-unstable, and Idempotency-Key stops working from Swift
Sources/Core/Serde/Encoder+AdditionalProperties.swift|var container = self.container(keyedBy: StringKey.self)|open empty request objects fail to encode before HTTP
Sources/Core/Serde/KeyedDecodingContainer+NullableResponse.swift|_ type: Nullable<T>.Type|an absent nullable response field goes back to failing the whole decode
Sources/Core/Networking/WhopRequest.swift|generatedAgainstApiVersionDate|the client stops sending its generated API-version pin
Sources/Core/Networking/WhopRequest.swift|X-Fern-SDK-Version|the client stops identifying itself on the wire
Sources/Core/Networking/HTTPClient.swift|WhopRequest.headers(over:|the client stops sending its generated API-version pin and identifying itself on the wire
Sources/Core/Networking/QueryParameter+QueryItems.swift|func queryItems(name:|structured query filters stop being encoded
Sources/Core/Networking/HTTPClient.swift|WhopRequest.queryItems(|structured query filters stop being encoded
Sources/Core/Networking/HTTPClient.swift|requestOptions?.additionalBodyProperties|the generated JSONValue extension pipeline has been lost
Sources/Core/Networking/HTTPClient.swift|isCancellation|a cancelled request throws a different type depending on maxRetries
PATCHES
[ "$failures" -eq 0 ]

# Generated query inputs have wire fixtures, and the test repairs reject mismatched examples.
python3 Scripts/check-query-inputs.py
python3 -m unittest discover -s Scripts -p 'test_*.py'

swift build --jobs "${SWIFT_BUILD_JOBS:-2}"
repair_tests
swift test --jobs "${SWIFT_TEST_JOBS:-1}"
