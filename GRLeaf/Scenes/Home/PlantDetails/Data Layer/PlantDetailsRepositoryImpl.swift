//
//  PlantDetailsRepositoryImpl.swift
//  GrLeaf
//
//  Created by Assistant on 21/07/2026.
//  Maintained by belal medhat.
//

import Foundation

final class PlantDetailsRepositoryImpl: PlantDetailsRepository {
    private let provider: PlantDetailsProvider

    init(provider: PlantDetailsProvider) {
        self.provider = provider
    }

    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity {
        try await provider.getPlantDetails(by: id).toEntity()
    }

    func getCountries() async throws -> [CountryEntity] {
        try await provider.getCountries().map { $0.toEntity() }
    }
}
