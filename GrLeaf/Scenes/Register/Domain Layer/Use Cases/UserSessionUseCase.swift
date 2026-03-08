//
//  UserSessionUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

import Foundation
protocol UserSessionUseCase {
    func saveSession(for token: String) throws
}

class UserSessionUseCaseImpl: UserSessionUseCase {
    private let authManagerRepository: AuthManagerRepositoryImpl

    init(authManagerRepository: AuthManagerRepositoryImpl) {
        self.authManagerRepository = authManagerRepository
    }
    
    func saveSession(for token: String) throws {
        try authManagerRepository.save(token)
    }

}
