//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 18/06/2026.
//

import Foundation
public struct PerDaySectionModel {
    let sectionTitle: String
    public let cardItem: PlantInfoCardModel
    public init(sectionTitle: String, cardItem: PlantInfoCardModel) {
        self.sectionTitle = sectionTitle
        self.cardItem = cardItem
    }
}
