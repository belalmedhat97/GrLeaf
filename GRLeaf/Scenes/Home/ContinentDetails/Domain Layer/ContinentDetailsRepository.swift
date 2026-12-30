//
//  ContinentDetailsRepository.swift
//  GrLeaf
//
//  Created by belal medhat.
//

protocol ContinentDetailsRepository {
    func getCountries(level1Codes: Set<String>) async throws -> [ContinentCountryEntity]
    func getPlants(distributionCode: String) async throws -> PlantsFeedEntity
}
