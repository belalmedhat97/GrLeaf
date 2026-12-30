//
//  SearchRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 26/08/2026.
//

protocol SearchRepository {
    func getPlants(query: SearchQuery) async throws -> PlantsFeedEntity
}
