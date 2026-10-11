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
    var familyInformation: FamilyDetailsPageModel
    private let dependencies: FamilyDependencies
    init(_ dependencies: FamilyDependencies) {
        self.dependencies = dependencies
        self.familyInformation = .init(header: .init(name: "\(dependencies.info.name)",
                                       subtitle: dependencies.info.slug + " " + "family",
                                       division: dependencies.info.division))
    }
    
    func openPlant(_ plant: FeaturedCardModel) {
        dependencies.openPlant(plant.id)
    }

    func getDetails() async {
        do {
            familyInformation.state = .loading
            familyInformation.plantsCounterState = .loading
            let response = try await dependencies.familyDetailsUseCase.getPlantsInFamily(by: dependencies.info.name)
            familyInformation.plantsCounterState = .loaded(
                .init(
                    count: response.total,
                    isLoading: false,
                    accessibilityLabel: "\(response.total.formatted()) plants"
                )
            )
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
            if plantsCards.isEmpty {
                let icon = StateImageModel(systemName: "leaf",
                                           size: 80,
                                           background: Tokens.Colors.Backgrounds.lightGreen,
                                           foreground: Tokens.Colors.Texts.subtitle)
                let model = ViewStateModel(title: "No Plants Found",
                                           body: "We couldn't find any plants matching your search. Try adjusting your filters or explore our full collection.",
                                                icon: icon)
                familyInformation.state = .empty(model)
            } else {
                let section = FamilyDetailsSectionModel(sectionTitle: "Related Plants",
                                                             items: plantsCards,
                                                             columns: [GridItem(.adaptive(minimum: 250))],
                                                             spacing: Tokens.Layout.size(.thirtyTwo))
                familyInformation.state = .loaded(section)
            }
        } catch(let error) {
            let errorState = ViewStateModel(title: "Something Went Wrong",
                                            body: error.localizedDescription,
                                            icon: .server)
            familyInformation.state = .failed(errorState)
            familyInformation.plantsCounterState = .idle
            print("loading families failed")
        }
    }
}
