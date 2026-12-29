//
//  ProfileRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat.
//

struct ProfileRepositoryImpl: ProfileRepository {
    private let provider: ProfileDataProvider
    private let secretsManager: SecretsManager

    init(
        provider: ProfileDataProvider,
        secretsManager: SecretsManager
    ) {
        self.provider = provider
        self.secretsManager = secretsManager
    }

    func getCurrentUser() async throws -> ProfileUser {
        let dto = try await provider.currentUser()
        return dto.toEntity()
    }

    func updateDisplayName(_ displayName: String, userID: String) async throws {
        try await provider.update(userID: userID, field: "displayName", value: displayName)
    }

    func updateEmail(_ email: String, userID: String) async throws {
        try await provider.update(userID: userID, field: "email", value: email)
    }

    func updatePassword(_ password: String, userID: String) async throws {
        try await provider.update(userID: userID, field: "password", value: password)
        try clearStoredCredentials()
    }

    func deleteAccount(userID: String) async throws {
        try await provider.delete(userID: userID)
        try clearStoredCredentials()
    }

    func logOut() async throws {
        try await provider.logOut()
        try clearStoredCredentials()
    }

    private func clearStoredCredentials() throws {
        try secretsManager.clear(for: .userToken)
        try secretsManager.clear(for: .userObjectID)
    }
}

private extension ProfileUserDTO {
    func toEntity() -> ProfileUser {
        ProfileUser(
            id: objectId,
            displayName: displayName ?? username,
            email: email ?? "",
            isEmailVerified: emailVerified ?? false
        )
    }
}
