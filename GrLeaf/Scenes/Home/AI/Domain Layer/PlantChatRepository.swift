//
//  PlantChatRepository.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

@MainActor
protocol PlantChatRepository {
    var messages: [ChatMessage] { get }
    var isAnswering: Bool { get }

    func ask(_ question: String, photo: ChatPhoto?) async throws
    func resetConversation()
}

enum ChatError: LocalizedError, Equatable {
    case requiresNewerOS
    case appleIntelligenceUnavailable
    case imageAnalysisUnavailable
    case requestFailed
    
    var value: String {
        switch self {
        case .requiresNewerOS:
            return "Photo questions require iOS 27 or later."
        case .appleIntelligenceUnavailable:
            return "GrLeaf AI requires Apple Intelligence to be enabled and ready."
        case .imageAnalysisUnavailable:
            return "Apple Intelligence photo analysis is unavailable on this device."
        case .requestFailed:
            return "GrLeaf AI couldn’t answer. Try again."
        }
    }

    var errorDescription: String? {
        value
    }
}
