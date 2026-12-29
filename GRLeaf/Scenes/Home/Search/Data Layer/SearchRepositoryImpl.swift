//
//  SearchRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat on 26/08/2026.
//

import Foundation

class SearchRepositoryImpl: SearchRepository {
    private let provider: SearchProvider

    init(provider: SearchProvider) {
        self.provider = provider
    }

    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
        try await provider.getPlants(query: query).toEntity()
    }
}
