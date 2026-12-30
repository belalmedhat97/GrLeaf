//
//  EmailVerificationEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 17/03/2026.
//

import Foundation

struct EmailVerificationEntity {
    let result: EmailVerificationResultEntity
}

struct EmailVerificationResultEntity {
    let exists: Bool
    let emailVerified: Bool
}
