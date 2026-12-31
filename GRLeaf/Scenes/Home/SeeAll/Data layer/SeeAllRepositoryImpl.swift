//
//  SeeAllRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation

class SeeAllRepositoryImpl: SeeAllRepository {
    private let provider: SeeAllProvider

    init(provider: SeeAllProvider) {
        self.provider = provider
    }

    func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsFeedEntity {
        try await provider.getPlantsByGenus(genus: genus, query: query).toEntity()
    }

    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
        try await provider.getPlants(query: query).toEntity()
    }

    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity {
        try await provider.getFamilies(query: query).toEntity()
    }

    func getGenus(query: SearchQuery) async throws -> GenusEntity {
        try await provider.getGenus(query: query).toEntity()
    }

    func getPlantsByDistribution(
        zone: String,
        query: SearchQuery
    ) async throws -> PlantsFeedEntity {
        try await provider.getPlantsByDistribution(zone: zone, query: query).toEntity()
    }
}
