//
//  PlantDetailsProvider.swift
//  GrLeaf
//
//  Created by Assistant on 21/07/2026.
//  Maintained by belal medhat.
//

import Foundation
import NetworkKit

protocol PlantDetailsProvider {
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO
    func getCountries() async throws -> [CountryDTO]
}

struct PlantDetailsProviderImpl: PlantDetailsProvider {
    let client: NetworkClient
    init(client: NetworkClient) {
        self.client = client
    }
    
    func getPlantDetails(by id: Int) async throws -> PlantDetailsDTO {
        return try await client.send(PlantDetailsRequest(id: id))
    }
    
    
    func getCountries() async throws -> [CountryDTO] {
        guard let url = Bundle.main.url(forResource: "Countries", withExtension: "json") else {
            throw NSError(
                domain: "Bundle",
                code: 404,
                userInfo: [NSLocalizedDescriptionKey: "countries.json not found"]
            )
        }
        
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([CountryDTO].self, from: data)
    }
}
