
//
//  SearchPageUseCase.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import Foundation
protocol SearchUseCase {
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity
}
struct SearchUseCaseImpl: SearchUseCase {
    private let repository: SearchRepository

    init(repository: SearchRepository) {
        self.repository = repository
    }
    
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity {
        let plantsFeaturedDto = try await repository.getPlants(query: query)
        return plantsFeaturedDto.toEntity()
    }
}
