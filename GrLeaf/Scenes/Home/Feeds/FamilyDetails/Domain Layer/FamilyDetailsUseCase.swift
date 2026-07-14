//
//  FamilyDetailsUseCase.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//

import Foundation

// MARK: - Protocol
protocol FamilyDetailsUseCase {
    func getPlantsInFamily(by id: String) async throws -> PlantsFeedEntity
}

// MARK: - Implementation
final class FamilyDetailsUseCaseImpl: FamilyDetailsUseCase {
    private let repository: FamilyDetailsRepository
    
    init(repository: FamilyDetailsRepository) {
        self.repository = repository
    }
    
    func getPlantsInFamily(by id: String) async throws -> PlantsFeedEntity {
        let dto = try await repository.getPlantsInFamily(by: id)
        return dto.toEntity()
    }
}

