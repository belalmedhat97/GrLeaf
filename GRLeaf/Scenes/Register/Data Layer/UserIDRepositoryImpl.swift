//
//  UserIDRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat.
//

final class UserIDRepositoryImpl: SaveUserIDRepository, ReadUserIDRepository {
    private let manager: SecretsManager

    init(manager: SecretsManager) {
        self.manager = manager
    }

    func saveUserID(_ userID: String) throws {
        try manager.save(userID, for: .userObjectID)
    }

    func readUserID() throws -> String {
        try manager.load(for: .userObjectID)
    }
}
