//
//  GenusModel.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//

import Foundation
struct GenusDTO: Decodable {
    let data: [GenusInformationDTO]
    let links: PaginationLinksDTO
    let meta: MetaDTO
}

struct GenusInformationDTO: Decodable {
    let id: Int
    let name: String
    let slug: String
    let links: GenusLinksDTO
    let family: FamilyDTO?
}

struct FamilyDTO: Decodable {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String
    let links: FamilyLinksDTO
}

struct GenusLinksDTO: Decodable {
    let `self`: String
    let plants: String
    let species: String
    let family: String?
}

extension GenusDTO {
    func toEntity() -> GenusEntity {
        .init(data: data.map { $0.toEntity() },
              links: links.toEntity(),
              total: meta.total)
    }
}

extension GenusInformationDTO {
    func toEntity() -> GenusInformationEntity {
        GenusInformationEntity(
            id: id,
            name: name,
            slug: slug,
            family: family?.toEntity()
        )
    }
}

extension FamilyDTO {
    func toEntity() -> FamilyEntity {
        FamilyEntity(
            id: id,
            name: name,
            commonName: commonName,
            slug: slug
        )
    }
}
