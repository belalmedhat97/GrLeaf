//
//  FamilyDetailsRepository.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//

import Foundation

protocol FamilyDetailsRepository {
    func getPlantsInFamily(by id: Int) async throws -> PlantsFeedDTO
}

// MARK: - Implementation
final class FamilyDetailsRepositoryImpl: FamilyDetailsRepository {
    
    private let provider: PlantsFeedProvider
    init(provider: PlantsFeedProvider) {
        self.provider = provider
    }
    
    func getPlantsInFamily(by id: Int) async throws -> PlantsFeedDTO {
        let response = try await provider.getPlants(page: id)
        return response
    }
}
