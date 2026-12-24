import Foundation

public final class AiChatMessagesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Lists every message of one Whop AI chat, oldest first, in one page.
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
    ///     _ = try await client.aiChatMessages.list(aiChatId: "ai_chat_id")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter aiChatId: The AI chat to list messages for, prefixed `aich_`.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(aiChatId: String, requestOptions: RequestOptions? = nil) async throws -> ListAiChatMessagesResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/ai_chat_messages",
            queryParams: [
                "ai_chat_id": .string(aiChatId)
            ],
            requestOptions: requestOptions,
            responseType: ListAiChatMessagesResponse.self
        )
    }

    /// Sends a user message to one of the authenticated user's Whop AI chats and starts an agent reply.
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
    ///     _ = try await client.aiChatMessages.create(request: .init(
    ///         aiChatId: "aich_xxxxxxxxxxxxxx",
    ///         text: "Can you check my payout status?"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateAiChatMessagesRequest, requestOptions: RequestOptions? = nil) async throws -> AiChatMessage {
        return try await httpClient.performRequest(
            method: .post,
            path: "/ai_chat_messages",
            body: request,
            requestOptions: requestOptions,
            responseType: AiChatMessage.self
        )
    }
}