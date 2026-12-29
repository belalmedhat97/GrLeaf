//
//  SessionRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 01/02/2026.
//

protocol SaveSessionRepository {
    func save(_ token: String) throws
}

protocol ReadSessionRepository {
    func read() throws -> String
}
