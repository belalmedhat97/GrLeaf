//
//  SeeAllRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

protocol SeeAllRepository {
    func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsFeedEntity
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity
    func getGenus(query: SearchQuery) async throws -> GenusEntity
    func getPlantsByDistribution(
        zone: String,
        query: SearchQuery
    ) async throws -> PlantsFeedEntity
}
