//
//  GenusRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//


import Foundation
protocol GenusRepository {
    func getGenus(query: SearchQuery) async throws -> GenusDTO
}
class GenusRepositoryImpl: GenusRepository {
    private let provider: GenusProvider

    init(provider: GenusProvider) {
        self.provider = provider
    }
    
    func getGenus(query: SearchQuery) async throws -> GenusDTO
    {
       let response = try await provider.getGenus(query: query)
        return response
    }
}
