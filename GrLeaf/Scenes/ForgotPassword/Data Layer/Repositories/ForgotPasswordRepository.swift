//
//  ResetPasswordRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 03/03/2026.
//

import Foundation
protocol ForgotPasswordRepository {
    func reset(for email: String) async throws -> Void
}

class ForgotPasswordRepositoryImpl: ForgotPasswordRepository {
    private let provider: ForgotPasswordDataProvider

    init(provider: ForgotPasswordDataProvider) {
        self.provider = provider
    }

    func reset(for email: String) async throws -> Void {
        try await provider.reset(for: email)
    }
}
