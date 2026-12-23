//
//  FamilyDetailsUseCase.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//  Maintained by belal medhat.
//

import Foundation

// MARK: - Protocol
protocol FamilyDetailsUseCase {
    func getPlantsInFamily(by name: String) async throws -> PlantsFeedEntity
}

// MARK: - Implementation
final class FamilyDetailsUseCaseImpl: FamilyDetailsUseCase {
    private let repository: FamilyDetailsRepository
    
    init(repository: FamilyDetailsRepository) {
        self.repository = repository
    }
    
    func getPlantsInFamily(by name: String) async throws -> PlantsFeedEntity {
        let dto = try await repository.getPlantsInFamily(by: name)
        return dto.toEntity()
    }
}

