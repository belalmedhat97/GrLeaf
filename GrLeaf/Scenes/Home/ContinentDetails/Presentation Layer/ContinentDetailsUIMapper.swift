import Foundation
import UIComponentsKit

struct ContinentDetailsUIMapper {
    var headerEyebrow: String { "EXPLORE" }
    var headerTitle: String { "Native Plants Finder" }
    var headerSubtitle: String { "Discover plants by geographic origin" }
    var allCountriesTitle: String { "All" }

    func mapHeader(continent: Continent) -> ViewState<ContinentDetailsHeaderModel> {
        .loaded(.init(
            continent: continent,
            eyebrow: headerEyebrow,
            title: headerTitle,
            subtitle: headerSubtitle
        ))
    }

    func mapContinentSelector(
        selectedContinent: Continent,
        onSelect: @escaping (Continent) -> Void
    ) -> ViewState<ContinentPillSelectorModel> {
        .loaded(.init(
            continents: Continent.allCases,
            selectedContinent: selectedContinent,
            onSelect: onSelect
        ))
    }

    func mapCountriesSection(
        state: ViewState<[SelectionMenuOption]>,
        continent: Continent,
        selectedCountryID: String?,
        onSelect: @escaping (String?) -> Void
    ) -> ViewState<ContinentCountriesSectionModel> {
        .loaded(.init(
            title: countriesTitle(continentTitle: continent.title),
            allCountriesTitle: allCountriesTitle,
            state: state,
            selectedCountryID: selectedCountryID,
            onSelectCountry: onSelect
        ))
    }

    func mapPlantsSection(
        state: ViewState<[FeaturedCardModel]>,
        locationTitle: String,
        showsSeeAll: Bool
    ) -> ViewState<GenericHorizontalSectionModel<FeaturedCardModel>> {
        switch state {
        case .idle:
            .idle
        case .loading:
            .loading
        case .loaded(let plants):
            .loaded(.init(
                header: .init(
                    title: plantsTitle(locationTitle: locationTitle),
                    buttonTitle: showsSeeAll ? "See All" : nil
                ),
                items: plants,
                spacing: 16
            ))
        case .empty(let state):
            .empty(state)
        case .failed(let state):
            .failed(state)
        }
    }

    func mapPlantsCounter(count: Int) -> ViewState<PlantsCounterModel> {
        .loaded(.init(
            count: count,
            isLoading: false,
            accessibilityLabel: plantsCountAccessibilityLabel(count: count)
        ))
    }

    func countriesTitle(continentTitle: String) -> String {
        "Countries in \(continentTitle)"
    }

    func plantsTitle(locationTitle: String) -> String {
        "Plants from \(locationTitle)"
    }

    func plantsCountAccessibilityLabel(count: Int) -> String {
        "\(count) plants"
    }

    func mapCountries(_ countries: [ContinentCountryEntity]) -> [SelectionMenuOption] {
        countries.map { .init(id: $0.id, title: $0.name) }
    }

    func mapPlants(_ plants: [PlantEntity]) -> [FeaturedCardModel] {
        plants.map {
            FeaturedCardModel(
                id: $0.id,
                iconUrl: URL(string: $0.imageUrl),
                title: $0.commonName ?? "",
                scientificName: $0.scientificName,
                family: $0.family,
                genus: $0.genus,
                year: $0.year,
                rank: $0.rank
            )
        }
    }

    func mapError(_ message: String) -> ViewStateModel {
        .init(title: "Something Went Wrong", body: message, icon: .server)
    }

    var noPlants: ViewStateModel {
        .init(
            title: "No Plants Found",
            body: "No plants are available for this geographic selection yet.",
            icon: .empty
        )
    }

    var noCountries: ViewStateModel {
        .init(
            title: "No Countries Found",
            body: "No countries are available for this continent yet.",
            icon: .empty
        )
    }
}
