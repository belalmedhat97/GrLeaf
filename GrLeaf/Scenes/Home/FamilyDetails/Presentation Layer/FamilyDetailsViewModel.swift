//
//  FamilyDetailsViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 28/06/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
@Observable
final class FamilyDetailsViewModel {
    var header: BasicHeaderModel?
    var familyDetails: FamilyDetailsSectionModel<FeaturedCardModel>?
    private let dependencies: FamilyDependencies
    init(_ dependencies: FamilyDependencies) {
        self.dependencies = dependencies
        
    }
    
    func getDetails() async {
        do {
            let response = try await dependencies.familyDetailsUseCase.getPlantsInFamily(by: dependencies.info.id)
            let plantsCards: [FeaturedCardModel] = response.plants.map { plant in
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
            familyDetails = .init(sectionTitle: "",
                                  items: plantsCards,
                                  columns: [GridItem(.adaptive(minimum: 250))],
                                  spacing: Tokens.Layout.size(.thirtyTwo))
            header = setHeader()
        } catch {
            print("loading families failed")
        }
    }
    
    func setHeader() -> BasicHeaderModel {
        return .init(primarylabelModel: .init(text: "\(dependencies.info.name + " " + "family")",
                                              style: .primary,
                                              isMultiline: true,
                                              multilineTextAlignment: .leading),
                     primaryLabelAlignment: .leading,
                     secondarylabelModel: .init(text: dependencies.info.slug,
                                                style: .secondary,
                                                isMultiline: true,
                                                multilineTextAlignment: .leading),
                     secondaryLabelAlignment: .leading)
    }
}
