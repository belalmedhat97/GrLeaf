//
//  UserSessionUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

import Foundation
protocol CreateSessionUseCase {
    func saveSession(for token: String) throws
}

class CreateSessionUseCaseImpl: CreateSessionUseCase {
    private let authManagerRepository: SaveSessionRepository

    init(authManagerRepository: SaveSessionRepository) {
        self.authManagerRepository = authManagerRepository
    }
    
    func saveSession(for token: String) throws {
        try authManagerRepository.save(token)
    }
}
