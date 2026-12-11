//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import Foundation
public struct PlantDetailsPageModel {
    let header: HeroHeaderModel
    let details: PlantDetailsInformaticModel
    public init(header: HeroHeaderModel,
                details: PlantDetailsInformaticModel) {
        self.header = header
        self.details = details
    }
}
