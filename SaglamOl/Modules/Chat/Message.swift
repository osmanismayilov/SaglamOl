//
//  Message.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 08.11.25.
//

import Foundation

public enum MessageRole: String, Codable { case user, assistant, system }

public struct Message: Codable, Hashable, Identifiable {
    public let id: UUID
    public let role: MessageRole
    public let text: String
    public let createdAt: Date

    public init(id: UUID = .init(), role: MessageRole, text: String, createdAt: Date = .init()) {
        self.id = id
        self.role = role
        self.text = text
        self.createdAt = createdAt
    }
}
