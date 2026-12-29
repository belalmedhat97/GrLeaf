//
//  ProfileRepository.swift
//  GrLeaf
//
//  Created by belal medhat.
//

protocol ProfileRepository {
    func getCurrentUser() async throws -> ProfileUser
    func updateDisplayName(_ displayName: String, userID: String) async throws
    func updateEmail(_ email: String, userID: String) async throws
    func updatePassword(_ password: String, userID: String) async throws
    func deleteAccount(userID: String) async throws
    func logOut() async throws
}
