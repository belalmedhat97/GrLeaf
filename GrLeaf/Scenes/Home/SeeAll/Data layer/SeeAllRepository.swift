//
//  SeeAllPageRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
protocol SeeAllRepository {
    func getPlants(query: SearchQuery) async throws -> PlantsDTO
    func getFamilies(query: SearchQuery) async throws -> FamiliesDTO
    func getGenus(query: SearchQuery) async throws -> GenusDTO
    func getPlantsByDistribution(zone: String,
                                 query: SearchQuery) async throws -> PlantsDTO

}
class SeeAllRepositoryImpl: SeeAllRepository {
    private let provider: SeeAllProvider

    init(provider: SeeAllProvider) {
        self.provider = provider
    }
    
    func getPlants(query: SearchQuery) async throws -> PlantsDTO
    {
        let response = try await provider.getPlants(query: query)
        return response
    }
    
    func getFamilies(query: SearchQuery) async throws -> FamiliesDTO
    {
       let response = try await provider.getFamilies(query: query)
        return response
    }
    
    func getGenus(query: SearchQuery) async throws -> GenusDTO
    {
       let response = try await provider.getGenus(query: query)
        return response
    }
    
    func getPlantsByDistribution(zone: String,
                                 query: SearchQuery) async throws -> PlantsDTO
    {
        let response = try await provider.getPlantsByDistribution(zone: zone, query: query)
        return response
    }
}
