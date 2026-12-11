//
//  PasswordResetUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 03/03/2026.
//

import Foundation
protocol ForgotPasswordUseCase {
    func requestReset(for email: String) async throws -> Void
}
class ForgotPasswordUseCaseImpl: ForgotPasswordUseCase {
    private let forgotPasswordRepository: ForgotPasswordRepositoryImpl

    init(forgotPasswordRepository: ForgotPasswordRepositoryImpl) {
        self.forgotPasswordRepository = forgotPasswordRepository
    }
    
    func requestReset(for email: String) async throws -> Void {
        let requestSuccess: Void = try await forgotPasswordRepository.reset(for: email)
        return requestSuccess
    }
}
