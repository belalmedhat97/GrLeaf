//
//  PlantsFeedUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
protocol PlantsFeedUseCase {
    func getPlants() async throws -> PlantsFeedEntity
}

class PlantsFeedUseCaseImpl: PlantsFeedUseCase {
    private let plantsFeedRepository: PlantsFeedRepository

    init(plantsFeedRepository: PlantsFeedRepository) {
        self.plantsFeedRepository = plantsFeedRepository
    }
    
    func getPlants() async throws -> PlantsFeedEntity {
        let plantsDto = try await plantsFeedRepository.getPlants()
        return plantsDto.toEntity()
    }
}
