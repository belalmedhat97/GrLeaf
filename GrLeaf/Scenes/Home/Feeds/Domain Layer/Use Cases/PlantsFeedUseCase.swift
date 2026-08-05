//
//  PlantsFeedUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
protocol PlantsFeedUseCase {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedEntity
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyEntity
}

class PlantsFeedUseCaseImpl: PlantsFeedUseCase {
    private let plantsFeedRepository: PlantsFeedRepository

    init(plantsFeedRepository: PlantsFeedRepository) {
        self.plantsFeedRepository = plantsFeedRepository
    }
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity {
        let plantDetailsDto = try await plantsFeedRepository.getPlantDetails(by: id)
        return plantDetailsDto.toEntity()
    }
    
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedEntity {
        let plantsFeaturedDto = try await plantsFeedRepository.getPlants(query: query)
        return plantsFeaturedDto.toEntity()
    }
    
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyEntity {
        let plantsFamilyDto = try await plantsFeedRepository.getFamilies(query: query)
        return plantsFamilyDto.toEntity()
    }
}
