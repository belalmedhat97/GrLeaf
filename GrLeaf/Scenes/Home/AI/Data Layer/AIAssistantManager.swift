//
//  AIAssistantManager.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import FoundationModels

@MainActor
protocol AIAssistantProtocol {
    func answer(_ prompt: String, photo: ChatPhoto?) async throws -> String
    func resetConversation()
}

@MainActor
final class AIAssistantManager: AIAssistantProtocol {
    private let model = SystemLanguageModel.default
    private var session: LanguageModelSession?

    func answer(_ prompt: String, photo: ChatPhoto?) async throws -> String {
        try Task.checkCancellation()
        guard model.isAvailable else {
            throw ChatError.appleIntelligenceUnavailable
        }

        guard let photo else {
            return try await conversationSession().respond(to: prompt).content
        }
        guard #available(iOS 27.0, *) else {
            throw ChatError.requiresNewerOS
        }
        guard model.capabilities.contains(.vision) else {
            throw ChatError.imageAnalysisUnavailable
        }
        return try await conversationSession().respond {
            prompt
            Attachment(photo.image, orientation: photo.orientation)
        }.content
    }

    func resetConversation() {
        session = nil
    }

    private func conversationSession() -> LanguageModelSession {
        if let session { return session }

        let session = LanguageModelSession(model: model, instructions: instructions)
        self.session = session
        return session
    }
}
