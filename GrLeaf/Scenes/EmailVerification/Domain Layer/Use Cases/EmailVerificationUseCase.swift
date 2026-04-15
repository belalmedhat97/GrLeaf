//
//  VerificationStatusUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 17/03/2026.
//

import Foundation
protocol EmailVerificationUseCase {
    func checkStatus(for email: String) async throws -> EmailVerificationEntity
    func requestVerification(for email: String) async throws -> Void
}

struct EmailVerificationUseCaseImpl: EmailVerificationUseCase {
    private let repository: EmailVerificationRepository
    init(repository: EmailVerificationRepository) {
        self.repository = repository
    }
    func checkStatus(for email: String) async throws -> EmailVerificationEntity {
        let emailVerificationDto = try await repository.checkStatus(for: email)
        return EmailVerificationEntity.init(emailVerificationDto.result)
    }
    
    func requestVerification(for email: String) async throws {
        try await repository.requestVerification(for: email)
    }
    
}
