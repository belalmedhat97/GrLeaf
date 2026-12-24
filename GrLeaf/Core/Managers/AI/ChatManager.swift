//
//  ChatManager.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Observation

@MainActor
@Observable
final class ChatManager: PlantChatRepository {
    private(set) var messages: [ChatMessage] = []
    private(set) var isAnswering = false

    private let assistant: any AIAssistantProtocol
    @ObservationIgnored private var requestToken = 0

    init(assistant: any AIAssistantProtocol) {
        self.assistant = assistant
    }

    func ask(_ question: String, photo: ChatPhoto?) async throws {
        guard !isAnswering else { return }

        requestToken += 1
        let token = requestToken
        messages.append(ChatMessage(text: question, photo: photo, role: .user))
        isAnswering = true
        defer {
            if requestToken == token {
                isAnswering = false
            }
        }

        do {
            let answer = try await assistant.answer(question, photo: photo)
            guard !Task.isCancelled, requestToken == token else { return }
            messages.append(ChatMessage(text: answer, role: .assistant))
        } catch is CancellationError {
            return
        } catch {
            guard !Task.isCancelled, requestToken == token else { return }
            throw (error as? ChatError) ?? .requestFailed
        }
    }

    func resetConversation() {
        requestToken += 1
        assistant.resetConversation()
        isAnswering = false
        messages = []
    }
}
