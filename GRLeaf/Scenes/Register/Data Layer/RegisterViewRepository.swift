//
//  RegisterViewRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation

class RegisterRepositoryImpl: RegisterRepository {
    private let provider: RegisterDataProvider

    init(provider: RegisterDataProvider) {
        self.provider = provider
    }

    func signUp(_ credentials: SignUpCredentials) async throws -> SignUpEntity {
        let request = SignUpRequest(
            displayName: credentials.displayName,
            username: credentials.username,
            email: credentials.email,
            password: credentials.password
        )
        let response = try await provider.signUp(with: request)
        return response.toEntity()
    }

    func signIn(_ credentials: SignInCredentials) async throws -> SignInEntity {
        let request = SignInRequest(
            email: credentials.email,
            password: credentials.password
        )
        let response = try await provider.signIn(with: request)
        return response.toEntity()
    }
}
