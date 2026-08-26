//
//  FamilyDetailsRepository.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//

import Foundation

protocol FamilyDetailsRepository {
    func getPlantsInFamily(by name: String) async throws -> PlantsFeedDTO
}

// MARK: - Implementation
final class FamilyDetailsRepositoryImpl: FamilyDetailsRepository {
    
    private let provider: FamilyDetailsProvider
    init(provider: FamilyDetailsProvider) {
        self.provider = provider
    }
    
    func getPlantsInFamily(by name: String) async throws -> PlantsFeedDTO {
        let response = try await provider.getPlantsForFamily(by: name)
        return response
    }
}
