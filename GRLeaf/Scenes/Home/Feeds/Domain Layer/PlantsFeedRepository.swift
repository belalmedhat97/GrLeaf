//
//  PlantsFeedRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

protocol PlantsFeedRepository {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyEntity
}
