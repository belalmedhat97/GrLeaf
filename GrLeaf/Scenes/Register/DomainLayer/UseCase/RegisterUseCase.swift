//
//  RegisterUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

import Foundation
protocol RegisterUseCase {
    func signUp(_ info: SignUpRequest) async throws -> SignUpEntity
    func signIn(_ info: SignInRequest) async throws -> SignInEntity
}
class RegisterUseCaseImpl: RegisterUseCase {
    private let registerRepository: RegisterRepository

    init(registerRepository: RegisterRepository) {
        self.registerRepository = registerRepository
    }
    
    func signUp(_ info: SignUpRequest) async throws -> SignUpEntity {
        let signUpDto = try await registerRepository.signUp(info)
        return SignUpEntity.init(signUpDto)
    }
    
    func signIn(_ info: SignInRequest) async throws -> SignInEntity {
        let signInDTO = try await registerRepository.signIn(info)
        return SignInEntity.init(signInDTO)
    }
}
