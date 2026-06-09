//
//  PlantsFeedDTO.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
struct PlantsFeedDTO: Decodable, Sendable {
    let data: [PlantInformationDTO]
    let links: PaginationLinksDTO
    let meta: MetaDTO
}
struct PlantInformationDTO: Decodable, Sendable {
       let author: String?
       let bibliography: String?
       let commonName: String?
       let family: String?
       let familyCommonName: String?
       let genus: String?
       let genusId: Int?
       let id: Int
       let links: SpeciesLinksDTO
       let imageUrl: String?
       let plantId: Int?
       let rank: String?
       let scientificName: String?
       let slug: String?
       let status: String?
       let synonyms: [String]
       let year: Int?
    
    enum CodingKeys: String, CodingKey {
        case author
        case bibliography
        case commonName = "common_name"
        case family
        case familyCommonName = "family_common_name"
        case genus
        case genusId = "genus_id"
        case id
        case links
        case imageUrl = "image_url"
        case plantId = "plant_id"
        case rank
        case scientificName = "scientific_name"
        case slug
        case status
        case synonyms
        case year
    }
}

struct SpeciesLinksDTO: Decodable {
    let genus: String
    let plant: String
    let selfLink: String

    enum CodingKeys: String, CodingKey {
        case genus
        case plant
        case selfLink = "self"
    }
}

// MARK: - Pagination Links
struct PaginationLinksDTO: Decodable {
    let first: String?
    let last: String?
    let next: String?
    let selfLink: String?

    enum CodingKeys: String, CodingKey {
        case first
        case last
        case next
        case selfLink = "self"
    }
}

// MARK: - Meta
struct MetaDTO: Decodable {
    let total: Int
}

extension PlantsFeedDTO {
    func toEntity() -> PlantsFeedEntity {
        PlantsFeedEntity(
            plants: data.map { $0.toEntity() },
            pagination: links.toEntity(),
            total: meta.total
        )
    }
}

extension PlantInformationDTO {
    func toEntity() -> PlantEntity {
        PlantEntity(
            id: id,
            author: author,
            bibliography: bibliography,
            commonName: commonName,
            family: family,
            familyCommonName: familyCommonName,
            genus: genus,
            genusId: genusId,
            plantId: plantId,
            rank: rank,
            scientificName: scientificName,
            slug: slug,
            status: status,
            synonyms: synonyms,
            year: year,
            links: links.toEntity(),
            imageUrl: imageUrl ?? ""
        )
    }
}

extension SpeciesLinksDTO {
    func toEntity() -> PlantLinksEntity {
        PlantLinksEntity(
            genusURL: genus,
            plantURL: plant,
            selfURL: selfLink
        )
    }
}

extension PaginationLinksDTO {
    func toEntity() -> PaginationEntity {
        PaginationEntity(
            first: first,
            last: last,
            next: next,
            current: selfLink
        )
    }
}
