//
//  EmailVerificationDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation

struct EmailVerificationDTO: Decodable, Sendable {
    let result: EmailVerificationResultDTO

    func toEntity() -> EmailVerificationEntity {
        EmailVerificationEntity(result: result.toEntity())
    }
}

struct EmailVerificationResultDTO: Decodable, Sendable {
    let exists: Bool
    let emailVerified: Bool

    func toEntity() -> EmailVerificationResultEntity {
        EmailVerificationResultEntity(
            exists: exists,
            emailVerified: emailVerified
        )
    }
}
