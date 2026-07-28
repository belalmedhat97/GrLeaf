//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import Foundation
public struct DistributionsSectionModel {
    let header: SectionTitleModel
    let locations: [PlantMapModel]
    let locationsTitles: [chipModel]
    public init(header: SectionTitleModel, locations: [PlantMapModel], locationsTitle: [chipModel]) {
        self.header = header
        self.locations = locations
        self.locationsTitles = locationsTitle
    }
}
