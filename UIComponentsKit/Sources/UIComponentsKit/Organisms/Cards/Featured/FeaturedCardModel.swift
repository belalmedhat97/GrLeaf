//
//  FeaturedCardModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/05/2026.
//

import Foundation
public struct FeaturedCardModel: Hashable {
    public let id: Int
    let iconUrl: URL?
    let title: String
    let scientificName: String?

    let family: String?
    let genus: String?
    let year: Int?
    let rank: String?
    let synonyms: [String]?

    public init(
        id: Int,
        iconUrl: URL?,
        title: String,
        scientificName: String? = nil,
        family: String? = nil,
        genus: String? = nil,
        year: Int? = nil,
        rank: String? = nil,
        synonyms: [String]? = nil
    ) {
        self.id = id
        self.iconUrl = iconUrl
        self.title = title
        self.scientificName = scientificName
        self.family = family
        self.genus = genus
        self.year = year
        self.rank = rank
        self.synonyms = synonyms
    }
}
