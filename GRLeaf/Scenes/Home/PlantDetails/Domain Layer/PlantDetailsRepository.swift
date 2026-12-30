//
//  PlantDetailsRepository.swift
//  GrLeaf
//
//  Created by Assistant on 21/07/2026.
//  Maintained by belal medhat.
//

protocol PlantDetailsRepository {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsEntity
    func getCountries() async throws -> [CountryEntity]
}
