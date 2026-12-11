//
//  RegisterRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation
import NetworkKit
protocol RegisterRepository {
    func signUp(_ info: SignUpRequest) async throws -> SignUpDTO
    func signIn(_ info: SignInRequest) async throws -> SignInDTO
}
class RegisterRepositoryImpl: RegisterRepository {
    private let provider: RegisterDataProvider

    init(provider: RegisterDataProvider) {
        self.provider = provider
    }

    func signUp(_ info: SignUpRequest) async throws -> SignUpDTO {
        let response = try await provider.signUp(with: info)
        return response
    }
    
    func signIn(_ info: SignInRequest) async throws -> SignInDTO {
        let response = try await provider.signIn(with: info)
        return response
    }
}
