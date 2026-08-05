//
//  PlantsFeedEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
// MARK: - Feed Entity
struct PlantsFeedEntity: Hashable {
    let plants: [PlantEntity]
    let pagination: PaginationEntity
    let total: Int
}

// MARK: - Plant Entity
struct PlantEntity: Hashable {
    let id: Int
    let author: String?
    let bibliography: String?
    let commonName: String?
    let family: String?
    let familyCommonName: String?
    let genus: String?
    let genusId: Int?
    let plantId: Int?
    let rank: String?
    let scientificName: String?
    let slug: String?
    let status: String?
    let synonyms: [String]
    let year: Int?
    let links: PlantLinksEntity
    let imageUrl: String
}

// MARK: - Links Entity
struct PlantLinksEntity: Hashable {
    let genusURL: String
    let plantURL: String
    let selfURL: String
}

// MARK: - Pagination Entity
struct PaginationEntity: Hashable {
    let first: String?
    let last: String?
    let next: String?
    let current: String?
}
