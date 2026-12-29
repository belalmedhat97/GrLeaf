//
//  GenusEntity.swift
//  GrLeaf
//
//  Created by belal medhat on 18/09/2026.
//


// MARK: - Genus Entity
struct GenusEntity {
    let data: [GenusInformationEntity]
    let links: PaginationEntity
    let total: Int
}

final class GenusInformationEntity {
    let id: Int
    let name: String
    let slug: String
    let family: FamilyEntity?

    init(
        id: Int,
        name: String,
        slug: String,
        family: FamilyEntity?
    ) {
        self.id = id
        self.name = name
        self.slug = slug
        self.family = family
    }
}
// MARK: - Family Entity
final class FamilyEntity {
    let id: Int
    let name: String
    let commonName: String?
    let slug: String

    init(
        id: Int,
        name: String,
        commonName: String?,
        slug: String
    ) {
        self.id = id
        self.name = name
        self.commonName = commonName
        self.slug = slug
    }
}
