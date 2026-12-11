//
//  EmailVerificationDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation
struct EmailVerificationDTO: Decodable, Sendable {
    let result: EmailVerificationResultDTO
}

struct EmailVerificationResultDTO: Decodable, Sendable {
    let exists: Bool
    let emailVerified: Bool
}
