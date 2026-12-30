//
//  ContinentDetailsRepositoryImpl.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

final class ContinentDetailsRepositoryImpl: ContinentDetailsRepository {
    private let provider: ContinentDetailsProvider

    init(provider: ContinentDetailsProvider) {
        self.provider = provider
    }

    func getCountries(level1Codes: Set<String>) async throws -> [ContinentCountryEntity] {
        let features = try await provider.getLevel4Regions().filter {
            level1Codes.contains($0.level1Code)
        }
        let groupedFeatures = Dictionary(grouping: features) { feature in
            let countryCode = feature.countryCode?.trimmingCharacters(in: .whitespacesAndNewlines)
            return countryCode.flatMap { $0.isEmpty ? nil : $0 } ?? feature.name
        }

        return groupedFeatures.map { id, features in
            let distributionCodes = Set(
                features.compactMap { feature -> String? in
                    let code = feature.level3Code
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .uppercased()
                    return code.count == 3 ? code : nil
                }
            )
            .sorted()

            let dto = ContinentCountryDTO(
                id: id,
                name: Locale.current.localizedString(forRegionCode: id) ?? features[0].name,
                distributionCodes: distributionCodes
            )
            return dto.toEntity()
        }
    }

    func getPlants(distributionCode: String) async throws -> PlantsFeedEntity {
        try await provider.getPlants(distributionCode: distributionCode).toEntity()
    }
}

private extension ContinentCountryDTO {
    func toEntity() -> ContinentCountryEntity {
        ContinentCountryEntity(
            id: id,
            name: name,
            distributionCodes: distributionCodes
        )
    }
}
