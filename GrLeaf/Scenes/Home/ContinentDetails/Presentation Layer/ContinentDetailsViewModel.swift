import Foundation
import UIComponentsKit

@MainActor
@Observable
final class ContinentDetailsViewModel {
    private(set) var pageModel: ContinentDetailsPageModel!

    private let dependencies: ContinentDetailsDependencies
    private var selectedContinent: Continent
    private var selectedCountryID: String?
    private var countriesState: UIComponentsKit.ViewState<[SelectionMenuOption]> = .loading
    private var plantsState: UIComponentsKit.ViewState<[FeaturedCardModel]> = .loading
    private var countriesByID: [String: ContinentCountryEntity] = [:]
    private var plantsTotal = 0
    private var loadTask: Task<Void, Never>?
    private var reloadGeneration = 0
    private var hasLoaded = false

    init(_ dependencies: ContinentDetailsDependencies) {
        self.dependencies = dependencies
        self.selectedContinent = dependencies.continent
        self.selectedCountryID = nil
        let mapper = dependencies.mapper
        self.pageModel = ContinentDetailsPageModel(
            headerState: mapper.mapHeader(continent: selectedContinent),
            continentSelectorState: mapper.mapContinentSelector(
                selectedContinent: selectedContinent,
                onSelect: { [weak self] in self?.selectContinent(id: $0.rawValue) }
            ),
            countriesSectionState: .loading,
            plantsSectionState: .loading,
            plantsCounterState: .loading
        )
    }

    func loadIfNeeded() async {
        guard !hasLoaded else { return }
        hasLoaded = true
        reloadGeneration += 1
        let generation = reloadGeneration
        prepareLoadingState(loadCountries: true)
        await reloadSelection(loadCountries: true, generation: generation)
    }

    func selectContinent(id: String) {
        guard let continent = Continent(rawValue: id),
              continent != selectedContinent else {
            return
        }

        selectedContinent = continent
        selectedCountryID = nil
        updateSelectionModels()
        startReload(loadCountries: true)
    }

    func selectCountry(id: String?) {
        if let id {
            guard countriesByID[id] != nil else { return }
        }
        guard id != selectedCountryID else { return }

        selectedCountryID = id
        updateSelectionModels()
        startReload(loadCountries: false)
    }

    func openPlant(_ plant: FeaturedCardModel) {
        dependencies.router.pushExplore(.plantDetails(String(plant.id)))
    }

    func openAllPlants() {
        guard plantsTotal > 20 else { return }

        if let countryID = selectedCountryID,
           let country = countriesByID[countryID] {
            dependencies.router.pushExplore(
                .seeAll(
                    .plantsByDistribution(
                        title: country.name,
                        codes: country.distributionCodes
                    )
                )
            )
        } else {
            dependencies.router.pushExplore(
                .seeAll(.plantsByContinent(selectedContinent))
            )
        }
    }

    private func startReload(loadCountries: Bool) {
        loadTask?.cancel()
        reloadGeneration += 1
        let generation = reloadGeneration
        prepareLoadingState(loadCountries: loadCountries)
        loadTask = Task { [weak self] in
            await self?.reloadSelection(
                loadCountries: loadCountries,
                generation: generation
            )
        }
    }

    private func prepareLoadingState(loadCountries: Bool) {
        if loadCountries {
            countriesState = .loading
            updateCountriesSection()
            countriesByID.removeAll()
        }
        plantsState = .loading
        plantsTotal = 0
        updatePlantsSection()
        pageModel.plantsCounterState = .loading
    }

    private func reloadSelection(loadCountries: Bool, generation: Int) async {
        if loadCountries {
            loadCountriesForSelection(generation: generation)
        }

        guard !Task.isCancelled, generation == reloadGeneration else { return }
        await loadPlantsForSelection(generation: generation)
    }

    private func loadCountriesForSelection(generation: Int) {
        do {
            let countries = try dependencies.useCase.getCountries(
                level1Codes: selectedContinent.tdwgLevel1Codes
            )
            guard generation == reloadGeneration else { return }
            countriesByID = Dictionary(uniqueKeysWithValues: countries.map { ($0.id, $0) })

            let options = dependencies.mapper.mapCountries(countries)
            countriesState = options.isEmpty
                ? .empty(dependencies.mapper.noCountries)
                : .loaded(options)
            updateCountriesSection()
        } catch {
            guard generation == reloadGeneration else { return }
            countriesByID.removeAll()
            countriesState = .failed(
                dependencies.mapper.mapError(error.localizedDescription)
            )
            updateCountriesSection()
        }
    }

    private func loadPlantsForSelection(generation: Int) async {
        let distributionCodes = selectedDistributionCodes

        do {
            let result = try await dependencies.useCase.getPlants(
                distributionCodes: distributionCodes
            )
            try Task.checkCancellation()
            guard generation == reloadGeneration else { return }

            let cards = dependencies.mapper.mapPlants(result.plants)
            plantsTotal = result.total
            updatePlantsCount(result.total)
            plantsState = cards.isEmpty
                ? .empty(dependencies.mapper.noPlants)
                : .loaded(cards)
            updatePlantsSection()
        } catch is CancellationError {
            return
        } catch {
            guard generation == reloadGeneration else { return }
            plantsState = .failed(
                dependencies.mapper.mapError(error.localizedDescription)
            )
            updatePlantsSection()
        }
    }

    private func updateSelectionModels() {
        pageModel.headerState = dependencies.mapper.mapHeader(continent: selectedContinent)
        pageModel.continentSelectorState = dependencies.mapper.mapContinentSelector(
            selectedContinent: selectedContinent,
            onSelect: { [weak self] in self?.selectContinent(id: $0.rawValue) }
        )
        updateCountriesSection()
        updatePlantsSection()
    }

    private func updateCountriesSection() {
        pageModel.countriesSectionState = dependencies.mapper.mapCountriesSection(
            state: countriesState,
            continent: selectedContinent,
            selectedCountryID: selectedCountryID,
            onSelect: { [weak self] in self?.selectCountry(id: $0) }
        )
    }

    private func updatePlantsSection() {
        let selectedCountryTitle = selectedCountryID.flatMap { countriesByID[$0]?.name }
        pageModel.plantsSectionState = dependencies.mapper.mapPlantsSection(
            state: plantsState,
            locationTitle: selectedCountryTitle ?? selectedContinent.title,
            showsSeeAll: plantsTotal > 20,
            onSelect: { [weak self] in self?.openPlant($0) },
            onSeeAll: { [weak self] in self?.openAllPlants() }
        )
    }

    private func updatePlantsCount(_ count: Int) {
        pageModel.plantsCounterState = dependencies.mapper.mapPlantsCounter(count: count)
    }

    private var selectedDistributionCodes: [String] {
        if let countryID = selectedCountryID,
           let country = countriesByID[countryID] {
            return country.distributionCodes
        }
        return selectedContinent.tdwgLevel1Codes.sorted()
    }
}
