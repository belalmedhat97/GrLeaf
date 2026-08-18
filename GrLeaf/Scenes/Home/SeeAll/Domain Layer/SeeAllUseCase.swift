//
//  SeeAllPageUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
protocol SeeAllUseCase {
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedEntity
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyEntity
}
struct SeeAllUseCaseImpl: SeeAllUseCase {
    private let repository: SeeAllRepository

    init(repository: SeeAllRepository) {
        self.repository = repository
    }
    
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedEntity {
        let plantsFeaturedDto = try await repository.getPlants(query: query)
        return plantsFeaturedDto.toEntity()
    }
    
    func getSpecies(query: PlantsFeedQuery) async throws -> PlantsFeedEntity {
        let speciesDto = try await repository.getSpecies(query: query)
        return speciesDto.toEntity()
    }
    
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyEntity {
        let plantsFamilyDto = try await repository.getFamilies(query: query)
        return plantsFamilyDto.toEntity()
    }
    
}
