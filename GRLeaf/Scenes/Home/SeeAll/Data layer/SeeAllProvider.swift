//
//  SeeAllProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 05/08/2026.
//

import Foundation
import NetworkKit

protocol SeeAllProvider {
    func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsDTO
    func getPlants(query: SearchQuery) async throws -> PlantsDTO
    func getFamilies(query: SearchQuery) async throws -> FamiliesDTO
    func getGenus(query: SearchQuery) async throws -> GenusDTO
    func getPlantsByDistribution(zone: String, query: SearchQuery) async throws -> PlantsDTO
}

struct SeeAllProviderImpl: SeeAllProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlantsByGenus(genus: String, query: SearchQuery) async throws -> PlantsDTO {
        try await client.send(PlantsByGenusRequest(query: query, genus: genus))
    }

    func getPlants(query: SearchQuery) async throws -> PlantsDTO {
        return try await client.send(PlantSearchRequest(query: query))
    }
    
    func getFamilies(query: SearchQuery) async throws -> FamiliesDTO {
        return try await client.send(FamilySearchRequest(query: query))
    }
    
    func getGenus(query: SearchQuery) async throws -> GenusDTO {
        return try await client.send(GenusRequest(query: query))
    }
    
    func getPlantsByDistribution(zone: String,
                                 query: SearchQuery) async throws -> PlantsDTO
    {
        return try await client.send(PlantDistributionsSearchRequest(query: query, zone: zone))

    }
}
