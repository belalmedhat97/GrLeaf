//
//  ProfileUseCase.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

struct ProfileUser: Equatable {
    let id: String
    let displayName: String
    let email: String
    let isEmailVerified: Bool
}

protocol ProfileUseCase {
    func getCurrentUser() async throws -> ProfileUser
    func updateDisplayName(_ displayName: String, userID: String) async throws
    func updateEmail(_ email: String, userID: String) async throws
    func updatePassword(_ password: String, userID: String) async throws
    func deleteAccount(userID: String) async throws
    func logOut() async throws
}

struct ProfileUseCaseImpl: ProfileUseCase {
    private let repository: ProfileRepository

    init(repository: ProfileRepository) {
        self.repository = repository
    }

    func getCurrentUser() async throws -> ProfileUser {
        try await repository.getCurrentUser()
    }

    func updateDisplayName(_ displayName: String, userID: String) async throws {
        try await repository.updateDisplayName(displayName, userID: userID)
    }

    func updateEmail(_ email: String, userID: String) async throws {
        try await repository.updateEmail(email, userID: userID)
    }

    func updatePassword(_ password: String, userID: String) async throws {
        try await repository.updatePassword(password, userID: userID)
    }

    func deleteAccount(userID: String) async throws {
        try await repository.deleteAccount(userID: userID)
    }

    func logOut() async throws {
        try await repository.logOut()
    }
}
