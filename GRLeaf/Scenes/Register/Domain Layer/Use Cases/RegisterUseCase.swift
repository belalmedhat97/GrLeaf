//
//  RegisterUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation

protocol RegisterUseCase {
    func signUp(_ credentials: SignUpCredentials) async throws -> SignUpEntity
    func signIn(_ credentials: SignInCredentials) async throws -> SignInEntity
}

class RegisterUseCaseImpl: RegisterUseCase {
    private let registerRepository: RegisterRepository

    init(registerRepository: RegisterRepository) {
        self.registerRepository = registerRepository
    }

    func signUp(_ credentials: SignUpCredentials) async throws -> SignUpEntity {
        try await registerRepository.signUp(credentials)
    }

    func signIn(_ credentials: SignInCredentials) async throws -> SignInEntity {
        try await registerRepository.signIn(credentials)
    }
}
