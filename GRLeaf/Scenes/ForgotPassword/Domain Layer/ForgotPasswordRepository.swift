//
//  ForgotPasswordRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 03/03/2026.
//

protocol ForgotPasswordRepository {
    func reset(for email: String) async throws -> Void
}
