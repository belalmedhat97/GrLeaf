//
//  RegisterRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 22/01/2026.
//

struct SignUpCredentials: Sendable {
    let displayName: String
    let username: String
    let email: String
    let password: String
}

struct SignInCredentials: Sendable {
    let email: String
    let password: String
}

protocol RegisterRepository {
    func signUp(_ credentials: SignUpCredentials) async throws -> SignUpEntity
    func signIn(_ credentials: SignInCredentials) async throws -> SignInEntity
}
