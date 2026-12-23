//
//  PlantDetailsUseCase.swift
//  GrLeaf
//
//  Created by Assistant on 21/07/2026.
//  Maintained by belal medhat.
//

import Foundation

protocol PlantDetailsUseCase {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity
    func getCountries(by codes: [String]) async throws -> [CountryEntity]
}

final class PlantDetailsUseCaseImpl: PlantDetailsUseCase {
    private let repository: PlantDetailsRepository
    init(repository: PlantDetailsRepository) {
        self.repository = repository
    }
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity {
        let dto = try await repository.getPlantDetails(by: id)
        return dto.toEntity()
    }
    
    func getCountries(by codes: [String]) async throws -> [CountryEntity] {
        let dto = try await repository.getCountries()
        var countries: [CountryEntity] = []
        codes.forEach { code in
            guard let country = dto.first(where: { $0.alpha3 == code }) else { return }
            countries.append(country.toEntity())
        }
        return countries
    }
}
