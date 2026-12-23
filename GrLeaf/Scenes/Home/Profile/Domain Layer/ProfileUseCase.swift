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
    let provider: ProfileDataProvider

    func getCurrentUser() async throws -> ProfileUser {
        let dto = try await provider.currentUser()
        return ProfileUser(
            id: dto.objectId,
            displayName: dto.displayName ?? dto.username,
            email: dto.email ?? "",
            isEmailVerified: dto.emailVerified ?? false
        )
    }

    func updateDisplayName(_ displayName: String, userID: String) async throws {
        try await provider.update(userID: userID, field: "displayName", value: displayName)
    }

    func updateEmail(_ email: String, userID: String) async throws {
        try await provider.update(userID: userID, field: "email", value: email)
    }

    func updatePassword(_ password: String, userID: String) async throws {
        try await provider.update(userID: userID, field: "password", value: password)
    }

    func deleteAccount(userID: String) async throws {
        try await provider.delete(userID: userID)
    }

    func logOut() async throws {
        try await provider.logOut()
    }
}
