//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/06/2026.
//

import Foundation
public struct PlantInfoCardModel {
    public let id: Int
    let imageUrl: URL?
    let commonName: String
    let scientificName: String
    let informaticList: [InformaticHeaderModel]
    let addToFavAction: () -> ()
    public init(id: Int,
                imageUrl: URL?,
                commonName: String,
                scientificName: String,
    informaticList: [InformaticHeaderModel],
                addToFavAction: @escaping () -> ()) {
        self.id = id
        self.imageUrl = imageUrl
        self.commonName = commonName
        self.scientificName = scientificName
        self.informaticList = informaticList
        self.addToFavAction = addToFavAction
    }
}
