//
//  PlantsFeedRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
protocol PlantsFeedRepository {
    func getPlants() async throws -> PlantsFeedDTO
}
class PlantsFeedRepositoryImpl: PlantsFeedRepository {
    private let provider: PlantsFeedProvider

    init(provider: PlantsFeedProvider) {
        self.provider = provider
    }

    func getPlants() async throws -> PlantsFeedDTO
    {
       let response = try await provider.getPlants()
        return response
    }
}
