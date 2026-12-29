//
//  UserIDRepository.swift
//  GrLeaf
//
//  Created by belal medhat.
//

protocol SaveUserIDRepository {
    func saveUserID(_ userID: String) throws
}

protocol ReadUserIDRepository {
    func readUserID() throws -> String
}
