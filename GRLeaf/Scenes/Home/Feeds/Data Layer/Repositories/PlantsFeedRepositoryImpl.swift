//
//  PlantsFeedRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation

class PlantsFeedRepositoryImpl: PlantsFeedRepository {
    private let provider: PlantsFeedProvider

    init(provider: PlantsFeedProvider) {
        self.provider = provider
    }

    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity {
        try await provider.getPlantDetails(by: id).toEntity()
    }

    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
        try await provider.getPlants(query: query).toEntity()
    }

    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity {
        try await provider.getFamilies(query: query).toEntity()
    }
}
