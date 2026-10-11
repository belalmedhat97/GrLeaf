//
//  PlantDetailsViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 21/07/2026.
//

import Foundation
import UIComponentsKit

@MainActor
@Observable
final class PlantDetailsViewModel {
    private var dependencies: PlantDetailsDependencies

    var uiMapper: PlantDetailsUIMapper = PlantDetailsUIMapper()
    var information: PlantDetailsPageModel?
    var state: ViewState<PlantDetailsPageModel> = .idle

    init(_ dependencies: PlantDetailsDependencies) {
        self.dependencies = dependencies
    }

    var shareText: String {
        guard let plant = uiMapper.details?.plant else { return "" }
        return "\(plant.scientificName) — \(plant.slug)"
    }
    
    func getDetails() async {
        state = .loading
        do {
            let result = try await dependencies.plantDetailsUseCase.getPlantDetails(by: Int(self.dependencies.id) ?? 0)
            let countriesAlphaCodes = result.plant.mainSpecies?.distributions.native.compactMap { $0.tdwgCode }
            guard let countriesAlphaCodes else { return }
            let countries = try await self.dependencies.plantDetailsUseCase.getCountries(by: countriesAlphaCodes)
            self.uiMapper.details = result
            self.uiMapper.countries = countries
            guard let info = self.uiMapper.asPlantDetailsPageModel else { return }
            state = .loaded(info)
        } catch {
            state = .failed(self.uiMapper.mapError(error.localizedDescription))
            print(error)
        }
    }
}
