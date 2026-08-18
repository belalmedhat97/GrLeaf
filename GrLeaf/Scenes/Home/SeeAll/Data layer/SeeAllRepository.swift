//
//  SeeAllPageRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
protocol SeeAllRepository {
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO
    func getSpecies(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
}
class SeeAllRepositoryImpl: SeeAllRepository {
    private let provider: SeeAllProvider

    init(provider: SeeAllProvider) {
        self.provider = provider
    }
    
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
    {
        let response = try await provider.getPlants(query: query)
        return response
    }
    
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO
    {
       let response = try await provider.getFamilies(query: query)
        return response
    }
    
    func getSpecies(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
    {
        let response = try await provider.getPlants(query: query)
        return response
    }
}
