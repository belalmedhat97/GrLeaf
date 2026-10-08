//
//  ExploreUIMapper.swift
//  GrLeaf
//
//  Created by belal medhat on 23/09/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
struct ExploreUIMapper {
    enum ExploreSection {
        case plants(Int)
        case genus(Int)
        case families(Int)
        case continents
        
        fileprivate var title: String {
            switch self {
            case .plants: "Plants"
            case .genus: "Genus"
            case .families: "Families"
            case .continents: "Continents"
            }
        }
        
        fileprivate var hasMoreTitle: String? {
            switch self {
            case .plants(let plants):
                plants > 20 ? "See All" : nil

            case .genus(let genus):
                genus > 20 ? "See All" : nil

            case .families(let families):
                families > 20 ? "See All" : nil

            case .continents:
                nil
            }
        }

        fileprivate var subtitle: String? {
            switch self {
            case .plants:
                "Discover plants near you"
            case .genus:
                "Featured genus of the week"
            case .families:
                "Explore botanical families"
            case .continents:
                "Explore plants around the world"
            }
        }
    }
    
    func mapLocationCard(_ onTapEnable: @escaping () -> Void) -> LocationCardModel {
        let chip = DefaultChipModel(icon: "📍",
                                    text: "Location based",
                                    style: .secondary)
        let header = BasicHeaderModel( primarylabelModel: .init(text: "Find Plants Near You",
                                                                style: .headline3),
                                       primaryLabelAlignment: .leading,
                                       secondarylabelModel: .init(text: "Discover native species in your area",
                                                                  style: .subtitle),
                                       secondaryLabelAlignment: .leading)
        let button = BasicButtonModel(title: "Enable Location",
                                      style: .option,
                                      height: 30,
                                      alignment: .center)
        return LocationCardModel(chip: chip,
                                 header: header,
                                 button: button,
                                 background: Tokens.Backgrounds.Cards.location,
                                 onButtonTap: {
            onTapEnable()
        })
    }
    
    func mapPlants(_ items: [PlantEntity]) -> [FeaturedCardModel] {
        items.map { plant in
            let url = URL(string: plant.imageUrl)
            let title = plant.commonName
            let scientificName = plant.scientificName
            let family = plant.family
            let genus = plant.genus
            let year = plant.year
            let rank = plant.rank
            return FeaturedCardModel(id: plant.id,
                                     iconUrl: url,
                                     title: title ?? "",
                                     scientificName: scientificName,
                                     family: family,
                                     genus: genus,
                                     year: year,
                                     rank: rank)
        }
    }
    
    func mapGenus(_ items: [GenusInformationEntity]) -> [GenusCardModel] {
        items.map { genus in
            GenusCardModel(
                id: genus.id,
                genusName: genus.name,
                familyName: genus.family?.name ?? "",
                slug: genus.slug
            )
        }
    }
    
    func mapFamilies(_ items: [FamilyInfoEntity]) -> [FamilyCardModel] {
        items.map { family in
            return FamilyCardModel(id: family.id, name: family.name, commonName: family.commonName, slug: family.slug, division: family.divisionOrder?.name)
        }
    }
    
    func mapSectionHeader(_ type: ExploreSection) -> SectionHeaderModel {
        return .init(
            title: type.title,
            subtitle: type.subtitle,
            buttonTitle: type.hasMoreTitle
        )
    }
    
    func mapError(_ description: String) -> ViewStateModel {
        return .init(title: "Something went wrong",
                     body: description,
                     icon: .server,
                     action: nil)
    }
    
    func mapAlert(_ onTap: @escaping () -> Void) -> UIAppAlert {
        return UIAppAlert(
            title: "Location Access Needed",
            message: "Please enable Location Services in Settings to see plants available in your area.",
            buttons: [
                .init(title: "Open Settings") {
                    onTap()
                },
                .init(
                    title: "Cancel",
                    style: .cancel
                )
            ]
        )
    }
}
