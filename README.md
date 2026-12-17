# Whop Swift SDK

Call the Whop API from Swift.
Use Swift 5.7 or later and iOS 15 or later.

## Install

No release carries this README's API yet.
The only tag, `1.0.11`, takes a `baseURL` and has no `environment`, so install the `main` branch.

In Xcode, add `https://github.com/whopio/whopsdk-swift` as a package.
Select the `main` branch.

For SwiftPM, add this entry to `dependencies` in `Package.swift`:

```swift
.package(url: "https://github.com/whopio/whopsdk-swift", branch: "main")
```

Add `.product(name: "WhopSDK", package: "whopsdk-swift")` to your target dependencies.

## Read products

This example reads public products from the sandbox environment.
Call `readProducts(token:)` with a sandbox API key.

```swift
import WhopSDK

func readProducts(token: String) async throws {
    let client = Whop(
        environment: .sandbox,
        token: token
    )
    let products = try await client.products.list(first: 1)
    print(products.data.count)
}
```

Pass your API key as `token` to create products.
Keep business API keys on your server.

## Environments

`environment` defaults to `.production`; pass `.sandbox` to test.
An environment names both of Whop's hosts: the API, and the vault host that receives card details.
To send every request to one URL instead, for example a proxy, pass `baseURL`:

```swift
let client = Whop(baseURL: "https://proxy.example.com/api/v1", token: token)
```

## Live reads

A live read answers now and again each time its answer changes.
Its client has `watch` and `waitFor` beside the read, taking the read's own parameters.

```swift
let stats = client.stats.timeSeries
for try await series in stats.watch(metric: "gmv_usd", from: "2026-11-01", to: "2026-11-30") {
    print(series.data)
}
```

`watch` reconnects after a dropped connection and ends when the read stops being live.
It asks the API to send only what changed and applies it, so each answer is still the whole answer.
Cancel the task that iterates it to stop it and close its connection.
`waitFor` returns the first answer its `until` accepts:

```swift
let series = try await stats.waitFor(
    metric: "gmv_usd", from: "2026-11-01", to: "2026-11-30",
    until: { !$0.data.points.isEmpty },
    timeout: 120
)
```

[API reference](reference.md) · [API guide](https://docs.whop.com/developer/quickstart)
