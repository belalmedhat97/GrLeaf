//
//  UserSessionUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

protocol CreateSessionUseCase {
    func saveSession(token: String, userID: String) throws
}

final class CreateSessionUseCaseImpl: CreateSessionUseCase {
    private let sessionRepository: SaveSessionRepository
    private let userIDRepository: SaveUserIDRepository

    init(
        sessionRepository: SaveSessionRepository,
        userIDRepository: SaveUserIDRepository
    ) {
        self.sessionRepository = sessionRepository
        self.userIDRepository = userIDRepository
    }

    func saveSession(token: String, userID: String) throws {
        try sessionRepository.save(token)
        try userIDRepository.saveUserID(userID)
    }
}
