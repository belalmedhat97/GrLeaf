//
//  AboutPlantSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import Foundation
public struct AboutPlantSectionModel {
    let header: SectionTitleModel
    let about: AboutCardModel
    public init(header: SectionTitleModel, about: AboutCardModel) {
        self.header = header
        self.about = about
    }
}
