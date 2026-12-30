//
//  FamilyDetailsRepository.swift
//  GrLeaf
//
//  Created by Assistant on 29/06/2026.
//  Maintained by belal medhat.
//

protocol FamilyDetailsRepository {
    func getPlantsInFamily(by name: String) async throws -> PlantsFeedEntity
}
