//
//  ContinentDetailsPage.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ContinentDetailsPage: View {
    @Bindable private var model: ContinentDetailsPageModel
    private let onSelectPlant: (PlantCardModel) -> Void
    private let onSeeAllPlants: () -> Void

    init(
        _ model: ContinentDetailsPageModel,
        onSelectPlant: @escaping (PlantCardModel) -> Void = { _ in },
        onSeeAllPlants: @escaping () -> Void = {}
    ) {
        self.model = model
        self.onSelectPlant = onSelectPlant
        self.onSeeAllPlants = onSeeAllPlants
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: Tokens.Layout.size(.twentyFour)) {
                ContinentPillSelectorTemplate(
                    model.continentSelectorState
                )
                ContinentDetailsHeaderTemplate(
                    model.headerState,
                    plantsCounterState: model.plantsCounterState
                )
                ContinentCountriesTemplate(
                    model.countriesSectionState
                )
                ContinentPlantsTemplate(
                    model.plantsSectionState,
                    onSelect: onSelectPlant,
                    onSeeAll: onSeeAllPlants
                ).padding(.horizontal, -Tokens.Layout.size(.sixteen))
            }
            .padding(Tokens.Layout.size(.sixteen))
        }
    }
}

#Preview("Continent Details – Loaded") {
    NavigationStack {
        ContinentDetailsPage(
            .previewLoaded
        )
    }
}

#Preview("Continent Details – Loading") {
    NavigationStack {
        ContinentDetailsPage(
            .previewLoading
        )
    }
}

private extension ContinentDetailsPageModel {
    static var previewLoaded: ContinentDetailsPageModel {
        .init(
            headerState: .loaded(.init(
                continent: .asia,
                eyebrow: "EXPLORE",
                title: "Native Plants Finder",
                subtitle: "Discover plants by geographic origin"
            )),
            continentSelectorState: .loaded(.init(
                continents: Continent.allCases,
                selectedContinent: .asia,
                onSelect: { _ in }
            )),
            countriesSectionState: .loaded(.init(
                title: "Countries in Asia",
                allCountriesTitle: "All",
                state: .loaded([
                    .init(id: "JP", title: "Japan"),
                    .init(id: "CN", title: "China"),
                    .init(id: "IN", title: "India"),
                    .init(id: "ID", title: "Indonesia")
                ]),
                selectedCountryID: nil,
                onSelectCountry: { _ in }
            )),
            plantsSectionState: .loaded(.init(
                header: .init(title: "Plants"),
                items: previewPlants,
                spacing: Tokens.Layout.size(.sixteen)
            )),
            plantsCounterState: .loaded(.init(
                count: 335_407,
                isLoading: false,
                accessibilityLabel: "335,407 plants"
            ))
        )
    }

    static var previewLoading: ContinentDetailsPageModel {
        .init(
            headerState: .loaded(.init(
                continent: .africa,
                eyebrow: "EXPLORE",
                title: "Native Plants Finder",
                subtitle: "Discover plants by geographic origin"
            )),
            continentSelectorState: .loaded(.init(
                continents: Continent.allCases,
                selectedContinent: .africa,
                onSelect: { _ in }
            )),
            countriesSectionState: .loading,
            plantsSectionState: .loading,
            plantsCounterState: .loading
        )
    }

    static var previewPlants: [PlantCardModel] {
        [
            .init(
                id: 1,
                iconUrl: URL(string: "https://images.unsplash.com/photo-1522383225653-ed111181a951"),
                title: "Common Cherry",
                scientificName: "Prunus serrulata",
                family: "Rosaceae",
                genus: "Prunus",
                year: 1830,
                rank: "species"
            ),
            .init(
                id: 2,
                iconUrl: URL(string: "https://images.unsplash.com/photo-1501004318641-b39e6451bec6"),
                title: "Japanese Maple",
                scientificName: "Acer palmatum",
                family: "Sapindaceae",
                genus: "Acer",
                year: 1784,
                rank: "species"
            )
        ]
    }
}
