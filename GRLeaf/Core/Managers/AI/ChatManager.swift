//
//  ChatManager.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

@MainActor
final class ChatManager: PlantChatRepository {
    private let assistant: any AIAssistantProtocol

    init(assistant: any AIAssistantProtocol) {
        self.assistant = assistant
    }

    func ask(_ question: String, photo: ChatPhoto?) async throws -> String {
        do {
            return try await assistant.answer(question, photo: photo)
        } catch is CancellationError {
            throw CancellationError()
        } catch {
            throw (error as? ChatError) ?? .requestFailed
        }
    }

    func resetConversation() {
        assistant.resetConversation()
    }
}
