//
//  FamilyDetailsRepositoryImpl.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//  Maintained by belal medhat.
//

import Foundation

final class FamilyDetailsRepositoryImpl: FamilyDetailsRepository {
    private let provider: FamilyDetailsProvider

    init(provider: FamilyDetailsProvider) {
        self.provider = provider
    }

    func getPlantsInFamily(by name: String) async throws -> PlantsFeedEntity {
        try await provider.getPlantsForFamily(by: name).toEntity()
    }
}
