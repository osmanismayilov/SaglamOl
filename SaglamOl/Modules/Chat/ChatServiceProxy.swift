//
//  ChatServiceProxy.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 08.11.25.
//

import Foundation

public final class ChatServiceProxy: ChatService {
    private let baseURL: URL
    private let session: URLSession

    public init(baseURL: URL, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
    }

    public func send(messages: [Message]) async throws -> String {
        let url = baseURL.appendingPathComponent("chat")
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")

        struct Outgoing: Encodable { let messages: [Item]; struct Item: Encodable { let role: String; let content: String } }
        let body = Outgoing(messages: messages.map { .init(role: $0.role.rawValue, content: $0.text) })
        req.httpBody = try JSONEncoder().encode(body)

        let (data, resp) = try await session.data(for: req)
        guard let http = resp as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            let status = (resp as? HTTPURLResponse)?.statusCode ?? -1
            throw NSError(domain: "ChatServiceProxy", code: status, userInfo: [NSLocalizedDescriptionKey: "Bad status: \(status)"])
        }

        struct Incoming: Decodable { let text: String }
        let decoded = try JSONDecoder().decode(Incoming.self, from: data)
        return decoded.text
    }
}
