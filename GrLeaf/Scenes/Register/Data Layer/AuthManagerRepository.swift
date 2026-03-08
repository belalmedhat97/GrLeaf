//
//  AuthManagerRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

import Foundation
import NetworkKit
protocol AuthManagerRepository {
    func save(_ token: String) throws
}

class AuthManagerRepositoryImpl: AuthManagerRepository {
    private let manager: SessionManager

    init(manager: SessionManager) {
        self.manager = manager
    }

    func save(_ token: String) throws {
        try manager.save(for: token)
    }

}
