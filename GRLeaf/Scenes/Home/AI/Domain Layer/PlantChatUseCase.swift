//
//  PlantChatUseCase.swift
//  GrLeaf
//
//  Created by belal medhat.
//

@MainActor
struct PlantChatUseCase {
    let repository: any PlantChatRepository

    func send(_ question: String, photo: ChatPhoto?) async throws -> String {
        try await repository.ask(question, photo: photo)
    }

    func resetConversation() {
        repository.resetConversation()
    }
}
