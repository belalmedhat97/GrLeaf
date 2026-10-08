//
//  PlantDetailUIMapper.swift
//  GrLeaf
//
//  Created by belal medhat on 22/07/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
enum detailsSections {
    case heroHeader
    case quickInfo(SectionTitleModel, QuickInfoModel)
    case about(SectionTitleModel, AboutCardModel)
    case map(SectionTitleModel, [PlantMapModel], [String])
    case taxonomy(SectionTitleModel, [TaxonomyNodeModel])
    
}
struct PlantDetailsUIMapper {
    var details: PlantDetailsEntity?
    var countries: [CountryEntity] = []
    var asPlantDetailsPageModel: PlantDetailsPageModel? {
        guard let header = getHeader(),
              let quick = getQuickInfo(),
              let about = getAbout(),
              let distributions = getDistributions(),
              let taxonomy = getTaxonomy()
        else { return nil }
        return .init(header: header,
                     details: .init(quickInfoSection: quick,
                                    aboutInfoSection: about,
                                    distributionsSection: distributions,
                                    taxonomySection: taxonomy))
    }
    
    func getHeader() -> HeroHeaderModel? {
        guard let plant = self.details?.plant else { return nil }
        let header: HeroHeaderModel = .init(
            imageURL: URL(string: plant.imageUrl ?? ""),
            placeholder: .init(.leafWhite),
            title: plant.slug,
            scientificName: plant.scientificName,
            description: ""
        )
        return header
    }
    
    func getAbout() -> AboutPlantSectionModel? {
        guard let plant = self.details?.plant else { return nil }
        let title = SectionTitleModel(title: "About this Plant", systemIcon: "book.pages")
        let about: AboutCardModel = .init(description: nil,
                                          observationsTitle: "Observations",
                                          observations: plant.observations ?? "",
                                          authorTitle: "Author",
                                          author: plant.author ?? "",
                                          BibliographyTitle: "Bibliography",
                                          Bibliography: plant.bibliography ?? "")
        return .init(header: title, about: about)
    }
    
    func getQuickInfo() -> QuickInfoSectionModel? {
        guard let plant = self.details?.plant.mainSpecies else { return nil }
        let title = SectionTitleModel(title: "Quick Info", systemIcon: "square.grid.2x2")
        let info = [
            QuickInfoModel(
                title: "Family",
                value: plant.family ?? "-",
                systemIcon: "arrow.triangle.branch"
            ),
            QuickInfoModel(
                title: "Genus",
                value: plant.genus ?? "-",
                systemIcon: "leaf"
            ),
            QuickInfoModel(
                title: "Rank",
                value: plant.rank?.capitalized ?? "-",
                systemIcon: "tag"
            ),
            QuickInfoModel(
                title: "Status",
                value: plant.status?.capitalized ?? "-",
                systemIcon: "checkmark.circle"
            ),
            QuickInfoModel(
                title: "Type",
                value: plant.vegetable == true ? "Vegetable" : "Wild",
                systemIcon: "leaf.arrow.triangle.circlepath"
            ),
            QuickInfoModel(
                title: "Year",
                value: plant.year.map(String.init) ?? "-",
                systemIcon: "calendar"
            )
        ]
        return .init(header: title, info: info)
    }
    
    func getDistributions() -> DistributionsSectionModel? {
        let title = SectionTitleModel(title: "Distribution", systemIcon: "mappin.and.ellipse")
        let locations: [PlantMapModel] = countries.map({ PlantMapModel(country: $0.country, coordinates: $0.coordinate) })
        let locationsTitles: [chipModel] = countries.map { chipModel(icon: $0.flag, text: $0.country) }
        return .init(header: title, locations: locations, locationsTitle: locationsTitles)
    }
    
    func getTaxonomy() -> TaxonomySectionModel? {
        guard let plant = self.details?.plant else { return nil }
        let title = SectionTitleModel(title: "Classification", systemIcon: "arrow.triangle.merge")
        let family = plant.family.name
        let genus = plant.genus.name
        let species = plant.mainSpecies?.scientificName ?? ""
        let taxonomy: [TaxonomyNodeModel] = [.init(rank: "Family", name: family),
                                             .init(rank: "Genus", name: genus),
                                             .init(rank: "Species", name: species, isActive: true)]
        return .init(header: title, taxonomies: taxonomy)
    }
    
    func mapError(_ description: String) -> ViewStateModel {
        return .init(title: "Something went wrong",
                     body: description,
                     icon: .server,
                     action: nil)
    }

}
