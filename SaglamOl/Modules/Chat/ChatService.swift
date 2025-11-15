//
//  ChatService.swift
//  SaglamOl
//
//  Created by Osman İsmayılov on 08.11.25.
//

import Foundation

public protocol ChatService {
    func send(messages: [Message]) async throws -> String
}
