//
//  GenusRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//

import Foundation

class GenusRepositoryImpl: GenusRepository {
    private let provider: GenusProvider

    init(provider: GenusProvider) {
        self.provider = provider
    }

    func getGenus(query: SearchQuery) async throws -> GenusEntity {
        try await provider.getGenus(query: query).toEntity()
    }
}
