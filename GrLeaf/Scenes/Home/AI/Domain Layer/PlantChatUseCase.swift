//
//  PlantChatUseCase.swift
//  GrLeaf
//
//  Created by belal medhat.
//

@MainActor
struct PlantChatUseCase {
    let repository: any PlantChatRepository

    var messages: [ChatMessage] { repository.messages }
    var isAnswering: Bool { repository.isAnswering }

    func send(_ question: String, photo: ChatPhoto?) async throws {
        try await repository.ask(question, photo: photo)
    }

    func resetConversation() {
        repository.resetConversation()
    }
}
