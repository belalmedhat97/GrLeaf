//
//  VerificationEmailRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation
import NetworkKit
protocol EmailVerificationRepository {
    func checkStatus(for email: String) async throws -> EmailVerificationDTO
    func requestVerification(for email: String) async throws -> Void
}
struct EmailVerificationRepositoryImpl: EmailVerificationRepository {
    private let provider: EmailVerificationDataProvider
    init(provider: EmailVerificationDataProvider) {
        self.provider = provider
    }

    func checkStatus(for email: String) async throws -> EmailVerificationDTO {
        let response = try await provider.getStatus(for: email)
        return response
    }
    
    func requestVerification(for email: String) async throws {
        return try await provider.sendVerification(for: email)
    }
    
    
}
