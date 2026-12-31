//
//  SeeAllUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation

protocol SeeAllUseCase {
    func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsFeedEntity
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity
    func getGenuses(query: SearchQuery) async throws -> GenusEntity
    func getPlantsByDistribution(
        zone: String,
        query: SearchQuery
    ) async throws -> PlantsFeedEntity
}

struct SeeAllUseCaseImpl: SeeAllUseCase {
    private let repository: SeeAllRepository

    init(repository: SeeAllRepository) {
        self.repository = repository
    }

    func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsFeedEntity {
        try await repository.getPlantsByGenus(genus: genus, query: query)
    }

    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
        try await repository.getPlants(query: query)
    }

    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity {
        try await repository.getFamilies(query: query)
    }

    func getGenuses(query: SearchQuery) async throws -> GenusEntity {
        try await repository.getGenus(query: query)
    }

    func getPlantsByDistribution(
        zone: String,
        query: SearchQuery
    ) async throws -> PlantsFeedEntity {
        try await repository.getPlantsByDistribution(zone: zone, query: query)
    }
}
