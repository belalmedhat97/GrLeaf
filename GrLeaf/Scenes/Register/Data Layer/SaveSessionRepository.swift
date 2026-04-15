//
//  AuthManagerRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

import Foundation
import NetworkKit
protocol SaveSessionRepository {
    func save(_ token: String) throws
}
protocol ReadSessionRepository {
    func read() throws -> String
}
class AuthManagerRepositoryImpl: SaveSessionRepository, ReadSessionRepository {
    private let manager: SessionManager

    init(manager: SessionManager) {
        self.manager = manager
    }

    func save(_ token: String) throws {
        try manager.save(for: token)
    }

    func read() throws -> String {
        try manager.getToken()
    }
}
