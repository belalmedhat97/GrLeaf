//
//  EmailVerificationRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation

struct EmailVerificationRepositoryImpl: EmailVerificationRepository {
    private let provider: EmailVerificationDataProvider

    init(provider: EmailVerificationDataProvider) {
        self.provider = provider
    }

    func checkStatus(for email: String) async throws -> EmailVerificationEntity {
        try await provider.getStatus(for: email).toEntity()
    }

    func requestVerification(for email: String) async throws {
        try await provider.sendVerification(for: email)
    }
}
