//
//  PlantsFeedRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
protocol PlantsFeedRepository {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
    func getPlants(query: PlantsFeedQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: FamiliesFeedQuery) async throws -> PlantsFamilyDTO

}
class PlantsFeedRepositoryImpl: PlantsFeedRepository {
    private let provider: PlantsFeedProvider

    init(provider: PlantsFeedProvider) {
        self.provider = provider
    }
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
    {
        let response = try await provider.getPlantDetails(by: id)
        return response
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
}
