//
//  SeeAllRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 26/08/2026.
//


import Foundation
protocol SearchRepository {
    func getPlants(query: SearchQuery) async throws -> PlantsDTO
}
class SearchRepositoryImpl: SearchRepository {
    private let provider: SearchProvider
    
    init(provider: SearchProvider) {
        self.provider = provider
    }
    
    func getPlants(query: SearchQuery) async throws -> PlantsDTO
    {
        let response = try await provider.getPlants(query: query)
        return response
    }
}
