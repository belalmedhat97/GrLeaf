//
//  PlantsFeedRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
protocol PlantsFeedRepository {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyDTO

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
    
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO
    {
        let response = try await provider.getPlants(query: query)
        return response
    }
    
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyDTO
    {
       let response = try await provider.getFamilies(query: query)
        return response
    }
}
