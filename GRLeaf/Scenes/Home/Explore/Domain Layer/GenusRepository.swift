//
//  GenusRepository.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//

protocol GenusRepository {
    func getGenus(query: SearchQuery) async throws -> GenusEntity
}
