//
//  PlantDetailsRepository.swift
//  GrLeaf
//
//  Created by Assistant on 21/07/2026.
//  Maintained by belal medhat.
//

import Foundation

protocol PlantDetailsRepository {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
    func getCountries() async throws -> [CountryDTO]
}

final class PlantDetailsRepositoryImpl: PlantDetailsRepository {
    private let provider: PlantDetailsProvider
    init(provider: PlantDetailsProvider) {
        self.provider = provider
    }
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO {
        return try await provider.getPlantDetails(by: id)
    }
    
    func getCountries() async throws -> [CountryDTO] {
        return try await provider.getCountries()
    }
}
