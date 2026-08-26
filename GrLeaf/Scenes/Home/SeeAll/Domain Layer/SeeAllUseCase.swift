//
//  SeeAllPageUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
protocol SeeAllUseCase {
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity
}
struct SeeAllUseCaseImpl: SeeAllUseCase {
    private let repository: SeeAllRepository

    init(repository: SeeAllRepository) {
        self.repository = repository
    }
    
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
        let plantsFeaturedDto = try await repository.getPlants(query: query)
        return plantsFeaturedDto.toEntity()
    }
    
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity {
        let plantsFamilyDto = try await repository.getFamilies(query: query)
        return plantsFamilyDto.toEntity()
    }
    
}
