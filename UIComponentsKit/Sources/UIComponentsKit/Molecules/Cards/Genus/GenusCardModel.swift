//
//  GenusCardModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/09/2026.
//

import Foundation

// Model for the genus card molecule.
public struct GenusCardModel: Hashable {
    public let id: Int
    public let genusName: String
    public let familyName: String
    public let slug: String

    public init(
        id: Int = 0,
        genusName: String,
        familyName: String,
        slug: String = ""
    ) {
        self.id = id
        self.genusName = genusName
        self.familyName = familyName
        self.slug = slug
    }
}
