//
//  EmailVerificationEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 17/03/2026.
//

import Foundation
struct EmailVerificationEntity {
    let result: EmailVerificationResultEntity
    init(_ dto: EmailVerificationResultDTO) {
        self.result = .init(dto)
    }
}

struct EmailVerificationResultEntity {
    let exists: Bool
    let emailVerified: Bool
    init(_ dto: EmailVerificationResultDTO) {
        self.exists = dto.exists
        self.emailVerified = dto.emailVerified
    }

    
}

