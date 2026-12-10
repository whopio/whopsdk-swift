import Foundation

public final class AccessTokensClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Creates a short-lived access token for Whop's web and mobile embedded components. With API key authentication, pass `account_id` or `user_id`; with OAuth, the token is issued for the OAuth user.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.accessTokens.create(request: .init())
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateAccessTokensRequest, requestOptions: RequestOptions? = nil) async throws -> AccessToken {
        return try await httpClient.performRequest(
            method: .post,
            path: "/access_tokens",
            body: request,
            requestOptions: requestOptions,
            responseType: AccessToken.self
        )
    }

    /// Creates a short-lived OIDC identity token for the app, account, or user that owns your API key, or for the user of your OAuth token. Send it to a service outside Whop to prove who is calling, with no shared secret. The `runtime` claim says where your code runs. It is `whop` when your app's server on Whop hosting created the token, and `external` for any other credential. A `whop` token also has `env`, which is `production` for the live build and `preview` for any other build, and `app_build_id`, the build that runs. The `sub` claim joins these as `key:value` segments, from the runtime to the environment. An app on Whop hosting gets `runtime:whop:account:biz_xxxxxxxxxxxxx:app:app_xxxxxxxxxxxxx:env:production`. The same app's API key used anywhere else gets `runtime:external:account:biz_xxxxxxxxxxxxx:app:app_xxxxxxxxxxxxx`. An account API key gets `runtime:external:account:biz_xxxxxxxxxxxxx`, and a user API key gets `runtime:external:user:user_xxxxxxxxxxxxx`. A service that matches a subject by prefix must end the prefix on a full segment and its `:`. An OAuth token gets `runtime:external:client:app_xxxxxxxxxxxxx:client_type:public:user:user_xxxxxxxxxxxxx`, and the token needs the `identity_token:create` scope. Its `client_id` claim is the app that the user approved. Its `client_type` claim is `confidential` when that app has a client secret, and `public` when it has none. A `public` app cannot prove that it made the request, so its `client_id` shows only which app the user approved. A service must accept a token with a `client_id` only from an app that it trusts. The `account_id`, `app_id`, `user_id`, `client_id` and `client_type` claims carry the same values one by one. The `typ` claim is always `identity`, which no other Whop token carries. The `api_key_id` claim is the API key that created the token, and a token from an OAuth token has none. To prove what your credential can reach, send `resource_id` and `permissions`. Whop checks that your credential holds each permission on that resource, as `GET /permissions` reports. The token then has the `resource_id` and `permissions` claims. An OAuth token proves only the permissions that its own scopes cover. These two claims do not change the `sub` claim, and a token without them proves no access. The `iss` claim is `https://api.whop.com`, and the service finds the signing keys through `https://api.whop.com/.well-known/openid-configuration`. Your app's server on Whop hosting can call this endpoint with no key of its own. A session or a token created from an API key cannot create an identity token.
    ///
    /// ```swift
    /// import Foundation
    /// import WhopSDK
    ///
    /// private func main() async throws {
    ///     let client = Whop(
    ///         baseURL: "https://api.whop.com/api/v1",
    ///         token: "<token>"
    ///     )
    ///
    ///     _ = try await client.accessTokens.identity(request: .init(audience: "https://database.example.com"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func identity(request: Requests.IdentityAccessTokensRequest, requestOptions: RequestOptions? = nil) async throws -> IdentityAccessTokensResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/access_tokens/identity",
            body: request,
            requestOptions: requestOptions,
            responseType: IdentityAccessTokensResponse.self
        )
    }
}