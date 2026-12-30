//
//  EmailVerificationRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

protocol EmailVerificationRepository {
    func checkStatus(for email: String) async throws -> EmailVerificationEntity
    func requestVerification(for email: String) async throws
}
