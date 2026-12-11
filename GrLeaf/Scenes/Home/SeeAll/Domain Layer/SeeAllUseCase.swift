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
    func getGenuses(query: SearchQuery) async throws -> GenusEntity
    func getPlantsByDistribution(zone: String,
                                 query: SearchQuery) async throws -> PlantsFeedEntity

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
    
    func getGenuses(query: SearchQuery) async throws -> GenusEntity {
        let plantsFamilyDto = try await repository.getGenus(query: query)
        return plantsFamilyDto.toEntity()
    }

    func getPlantsByDistribution(zone: String,
                                 query: SearchQuery) async throws -> PlantsFeedEntity {
        let plantsDto = try await repository.getPlantsByDistribution(zone: zone, query: query)
        return plantsDto.toEntity()
    }
}
