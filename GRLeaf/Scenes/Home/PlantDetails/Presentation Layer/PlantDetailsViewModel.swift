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
    private var favoriteObjectID: String?

    var uiMapper: PlantDetailsUIMapper = PlantDetailsUIMapper()
    var information: PlantDetailsPageModel?
    var isSaved = false
    var isUpdatingFavorite = false
    var state: ViewState<PlantDetailsPageModel> = .idle
    var toast: BasicToastModel { dependencies.toastManager.toast }

    init(_ dependencies: PlantDetailsDependencies) {
        self.dependencies = dependencies
    }

    var showsPlantActions: Bool {
        if case .loaded = state { return true }
        return false
    }

    var shareText: String {
        guard let plant = uiMapper.details?.plant else { return "" }
        return "\(plant.scientificName) — \(plant.slug)"
    }
    
    func toggleFavorite() async {
        guard !isUpdatingFavorite else { return }

        if isSaved {
            await removeFavorite()
        } else {
            await saveFavorite()
        }
    }

    private func saveFavorite() async {
        guard !isSaved,
              let plant = uiMapper.details?.plant,
              let species = plant.mainSpecies else { return }

        isUpdatingFavorite = true
        defer { isUpdatingFavorite = false }

        let favorite = CreateFavoriteEntity(
            family: species.family ?? plant.family.name,
            genus: species.genus ?? plant.genus.name,
            year: species.year,
            rank: species.rank ?? "species",
            plantID: dependencies.id,
            imageURL: plant.imageUrl ?? ""
        )

        do {
            favoriteObjectID = try await dependencies.favoritesUseCase.createFavorite(favorite)
            isSaved = true
            dependencies.toastManager.show(message: "Plant saved to favorites", type: .success)
        } catch {
            dependencies.toastManager.show(message: error.localizedDescription, type: .error)
        }
    }

    private func removeFavorite() async {
        guard let favoriteObjectID else { return }

        isUpdatingFavorite = true
        defer { isUpdatingFavorite = false }

        do {
            try await dependencies.favoritesUseCase.deleteFavorite(objectID: favoriteObjectID)
            self.favoriteObjectID = nil
            isSaved = false
            dependencies.toastManager.show(message: "Plant removed from favorites", type: .success)
        } catch {
            dependencies.toastManager.show(message: error.localizedDescription, type: .error)
        }
    }

    func getDetails() async {
        state = .loading
        do {
            async let detailsRequest = dependencies.plantDetailsUseCase.getPlantDetails(by: Int(dependencies.id) ?? 0)
            async let favoriteRequest = dependencies.favoritesUseCase.getFavorite(plantID: dependencies.id)

            let result = try await detailsRequest
            let countriesAlphaCodes = result.plant.mainSpecies?.distributions.native.compactMap { $0.tdwgCode } ?? []
            let countries = try await dependencies.plantDetailsUseCase.getCountries(by: countriesAlphaCodes)
            let savedFavorite = try await favoriteRequest

            favoriteObjectID = savedFavorite?.objectID
            isSaved = savedFavorite != nil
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
