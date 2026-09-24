//
//  SeeAllPageRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
protocol SeeAllRepository {
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO
    func getFamilies(query: SearchQuery) async throws -> PlantsFamilyDTO
    func getGenus(query: SearchQuery) async throws -> GenusDTO

}
class SeeAllRepositoryImpl: SeeAllRepository {
    private let provider: SeeAllProvider

    init(provider: SeeAllProvider) {
        self.provider = provider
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
    
    func getGenus(query: SearchQuery) async throws -> GenusDTO
    {
       let response = try await provider.getGenus(query: query)
        return response
    }
}
