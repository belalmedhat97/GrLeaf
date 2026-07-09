//
//  PlantsFeedUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
protocol PlantsFeedUseCase {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity
    func getPlants(page: Int) async throws -> PlantsFeedEntity
    func getFamilies(page: Int) async throws -> PlantsFamilyEntity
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
    
    func getPlants(page: Int) async throws -> PlantsFeedEntity {
        let plantsFeaturedDto = try await plantsFeedRepository.getPlants(page: page)
        return plantsFeaturedDto.toEntity()
    }
    
    func getFamilies(page: Int) async throws -> PlantsFamilyEntity {
        let plantsFamilyDto = try await plantsFeedRepository.getFamilies(page: page)
        return plantsFamilyDto.toEntity()
    }
}
