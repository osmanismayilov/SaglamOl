//
//  ChatViewModel.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 08.11.25.
//

import Foundation
import Combine
@MainActor
public final class ChatViewModel: ObservableObject {
    @Published public private(set) var messages: [Message] = []
    @Published public private(set) var isSending: Bool = false

    private let service: ChatService

    public init(service: ChatService) {
        self.service = service
        messages.append(Message(role: .system, text: "You are a friendly assistant for this app."))
    }

    public func sendUser(_ text: String) {
        guard text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false, isSending == false else { return }
        let userMsg = Message(role: .user, text: text)
        messages.append(userMsg)
        Task { await sendToServer() }
    }

    private func sendToServer() async {
        isSending = true
        defer { isSending = false }
        do {
            let reply = try await service.send(messages: messages)
            let assistant = Message(role: .assistant, text: reply)
            messages.append(assistant)
        } catch {
            messages.append(Message(role: .assistant, text: "Xəta baş verdi: \(error.localizedDescription)"))
        }
    }
}
