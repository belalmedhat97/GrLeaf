//
//  AuthManager.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

import Foundation
protocol SessionManager {
    func save(for token: String) throws
    func getToken() throws -> String
    func invalidate() throws
}

final class SessionManagerImpl: SessionManager {
    private let tokenManager: SecretsManager
    init(tokenManager: SecretsManager) {
        self.tokenManager = tokenManager
//        do {
//            try self.invalidate()
//        } catch {
//            print(error)
//        }
    }
    
    func save(for token: String) throws {
        try tokenManager.save(token, for: .userToken)
    }
    
    func getToken() throws -> String {
        let token = try tokenManager.load(for: .userToken)
        return token
    }
    
    func invalidate() throws {
        try tokenManager.clear(for: .userToken)
    }
}
