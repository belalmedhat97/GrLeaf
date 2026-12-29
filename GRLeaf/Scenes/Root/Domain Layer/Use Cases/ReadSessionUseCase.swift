//
//  ReadSessionUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 05/04/2026.
//

import Foundation
protocol ReadSessionUseCase {
    func get() throws -> String
}
class ReadSessionUseCaseImpl: ReadSessionUseCase {
    private let authManagerRepository: ReadSessionRepository

    init(authManagerRepository: ReadSessionRepository) {
        self.authManagerRepository = authManagerRepository
    }
    
    func get() throws -> String {
        try authManagerRepository.read()
    }
}
