//
//  AIAssistantManager.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation
import FoundationModels
import ImageIO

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
        guard let source = CGImageSourceCreateWithData(photo.data as CFData, nil),
              let cgImage = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
            throw ChatError.requestFailed
        }
        return try await conversationSession().respond {
            prompt
            Attachment(cgImage, orientation: photo.orientation.cgImageOrientation)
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

private extension ChatPhotoOrientation {
    var cgImageOrientation: CGImagePropertyOrientation {
        switch self {
        case .up: .up
        case .upMirrored: .upMirrored
        case .down: .down
        case .downMirrored: .downMirrored
        case .left: .left
        case .leftMirrored: .leftMirrored
        case .right: .right
        case .rightMirrored: .rightMirrored
        }
    }
}
