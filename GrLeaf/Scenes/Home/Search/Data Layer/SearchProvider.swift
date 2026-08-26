//
//  SeeAllProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 26/08/2026.
//

import NetworkKit
protocol SearchProvider {
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO
}

struct SearchProviderImpl: SearchProvider {
    
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlants(query: SearchQuery) async throws -> PlantsFeedDTO {
        return try await client.send(PlantSearchRequest(query: query))
    }
}
