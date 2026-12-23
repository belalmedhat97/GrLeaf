//
//  ContinentDetailsUseCase.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

protocol ContinentDetailsUseCase {
    func getCountries(level1Codes: Set<String>) throws -> [ContinentCountryEntity]
    func getPlants(distributionCodes: [String]) async throws -> ContinentPlantsEntity
}

final class ContinentDetailsUseCaseImpl: ContinentDetailsUseCase {
    private let repository: ContinentDetailsRepository

    init(repository: ContinentDetailsRepository) {
        self.repository = repository
    }

    func getCountries(level1Codes: Set<String>) throws -> [ContinentCountryEntity] {
        try repository.getCountries(level1Codes: level1Codes)
            .map {
                ContinentCountryEntity(
                    id: $0.id,
                    name: $0.name,
                    distributionCodes: $0.distributionCodes
                )
            }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    func getPlants(distributionCodes: [String]) async throws -> ContinentPlantsEntity {
        var plants: [PlantEntity] = []
        var total = 0

        for code in distributionCodes {
            try Task.checkCancellation()
            let result = try await repository.getPlants(distributionCode: code).toEntity()
            plants.append(contentsOf: result.plants)
            total += result.total
        }

        let uniquePlants = Dictionary(grouping: plants, by: \.id)
            .compactMap(\.value.first)

        return ContinentPlantsEntity(plants: uniquePlants, total: total)
    }
}
