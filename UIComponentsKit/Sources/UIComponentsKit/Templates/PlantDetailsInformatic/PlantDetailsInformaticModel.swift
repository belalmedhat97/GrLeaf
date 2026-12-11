//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import Foundation
public struct PlantDetailsInformaticModel {
    let quickInfoSection: QuickInfoSectionModel
    let aboutInfoSection: AboutPlantSectionModel
    let distributionsSection: DistributionsSectionModel
    let taxonomySection: TaxonomySectionModel
    public init(quickInfoSection: QuickInfoSectionModel,
                aboutInfoSection: AboutPlantSectionModel,
                distributionsSection: DistributionsSectionModel,
                taxonomySection: TaxonomySectionModel) {
        self.quickInfoSection = quickInfoSection
        self.aboutInfoSection = aboutInfoSection
        self.distributionsSection = distributionsSection
        self.taxonomySection = taxonomySection
    }
}
