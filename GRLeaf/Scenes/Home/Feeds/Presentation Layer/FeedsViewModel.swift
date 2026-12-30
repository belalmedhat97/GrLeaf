//
//  FeedsViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI

enum FeedsSection {
    case plantPerDay
    case featured
    case family
}

enum FeedsResult {
    case plantPerDay(PerDaySectionModel)
    case features([PlantCardModel])
    case family([FamilyCardModel])
    case error(FeedsSection, String)
    case cancelled
}

@Observable
final class FeedsViewModel {
    enum feedType {
        case plant
        case family
    }
    var feedsInformation: FeedsPageModel
    private var feedTask: Task<Void, Never>?
    
    private let dependencies: FeedsDependencies
    var router: MainTabViewRouter
    var toast: BasicToastModel { dependencies.toastManager.toast }

    init(_ dependencies: FeedsDependencies) {
        self.dependencies = dependencies
        self.router = dependencies.router
        self.feedsInformation = .init(
            plantPerDayState: .loading,
            featuredState: .loading,
            familyState: .loading
        )
    }
    // MARK: - Public
    
    private func loadFeatured() async throws -> [PlantCardModel] {
        let weekOfYear = Calendar.current.component(.weekOfYear, from: Date())
        let response = try await dependencies.plantsFeedsUseCase.getPlants(query: .init(page: weekOfYear))
        let featuredPlantCards: [PlantCardModel] = response.plants.map { plant in
            let url = URL(string: plant.imageUrl)
            let title = plant.commonName
            let scientificName = plant.scientificName
            let family = plant.family
            let genus = plant.genus
            let year = plant.year
            let rank = plant.rank
            return PlantCardModel(id: plant.id,
                                     iconUrl: url,
                                     title: title ?? "",
                                     scientificName: scientificName,
                                     family: family,
                                     genus: genus,
                                     year: year,
                                     rank: rank)
        }
        return featuredPlantCards
    }
    
    
    private func loadFamilies() async throws -> [FamilyCardModel] {
        let specificPage = Int.random(in: 1...35)
        let response = try await dependencies.plantsFeedsUseCase.getFamilies(query: .init(page: specificPage))
        let familyCards: [FamilyCardModel] = response.data.map { family in
            return FamilyCardModel(id: family.id, name: family.name, commonName: family.commonName, slug: family.slug, division: family.divisionOrder?.name)
        }
        return familyCards
    }
    
    private func loadPlantPerDay() async throws -> PerDaySectionModel {
        let dayOfYear = Calendar.current.ordinality(
            of: .day,
            in: .year,
            for: Date()
        )
        let response = try await dependencies.plantsFeedsUseCase.getPlantDetails(by: dayOfYear ?? 1)
        let plantDetails = response.plant
        let plantImage = URL(string: plantDetails.imageUrl ?? "")
        var originPlaces: String = ""
        if let plantSpecies = plantDetails.mainSpecies {
            if plantSpecies.distribution.native.count > 3 {
                originPlaces = "\(plantSpecies.distribution.native.prefix(3).joined(separator: ", "))"
            } else {
                originPlaces = plantSpecies.distribution.native.joined(separator: ", ")
            }
        }
        
        let informaticList = [InformaticHeaderModel(label: "Family", value: plantDetails.family.name),
                              InformaticHeaderModel(label: "Genus", value: plantDetails.genus.name),
                              InformaticHeaderModel(label: "Origin", value: originPlaces),
                              InformaticHeaderModel(label: "Edible", value: plantDetails.mainSpecies?.edible.description ?? "")]
        let plantInformation = PlantInfoCardModel(id: 100,
                                                  imageUrl: plantImage,
                                                  commonName: plantDetails.scientificName,
                                                  scientificName: plantDetails.slug,
                                                  informaticList: informaticList,
                                                  addToFavAction: {})
        return PerDaySectionModel(sectionTitle: "✨ Plant of the day", cardItem: plantInformation)
    }
    
    func loadFeedsIfNeeded() {
        guard !feedsInformation.isContentLoaded else { return }
        
        startLoadingFeeds()
    }
    
    func loadFeeds() async {
        startLoadingFeeds()
        await feedTask?.value
    }
    
    private func startLoadingFeeds() {
        guard feedTask == nil else { return }
        
        feedTask = Task { [weak self] in
            guard let self else { return }
            
            await MainActor.run {
                self.feedsInformation.plantPerDayState = .loading
                self.feedsInformation.featuredState = .loading
                self.feedsInformation.familyState = .loading
            }
            
            await self.performLoadFeeds()
            
            await MainActor.run {
                self.feedTask = nil
            }
        }
    }
    
    private func performLoadFeeds() async {
        await withTaskGroup(of: FeedsResult.self) { group in
            group.addTask {
                do {
                    return .family(try await self.loadFamilies())
                } catch is CancellationError {
                    return .cancelled
                } catch {
                    return .error(.family, error.localizedDescription)
                }
            }
            
            group.addTask {
                do {
                    return .features(try await self.loadFeatured())
                } catch is CancellationError {
                    return .cancelled
                } catch {
                    return .error(.featured, error.localizedDescription)
                }
            }
            
            group.addTask {
                do {
                    return .plantPerDay(try await self.loadPlantPerDay())
                } catch is CancellationError {
                    return .cancelled
                } catch {
                    return .error(.plantPerDay, error.localizedDescription)
                }
            }
            
            for await result in group {
                switch result {
                case .family(let value):
                    await MainActor.run {
                        feedsInformation.familyState = .loaded(
                            .init(
                                header: .init(
                                    title: "Families",
                                    buttonTitle: "See All"
                                ),
                                items: value,
                                spacing: 16
                            )
                        )
                    }
                case .features(let value):
                    await MainActor.run {
                        feedsInformation.featuredState = .loaded(
                            .init(
                                header: .init(
                                    title: "Featured",
                                    buttonTitle: "See All"
                                ),
                                items: value,
                                spacing: 16
                            )
                        )
                    }
                case .plantPerDay(let value):
                    await MainActor.run {
                        feedsInformation.plantPerDayState = .loaded(value)
                    }
                case .error(let section, let message):
                    let state = ViewStateModel(
                        title: "Something Went Wrong",
                        body: message,
                        icon: .server
                    )
                    await MainActor.run {
                        switch section {
                        case .plantPerDay:
                            feedsInformation.plantPerDayState = .failed(state)
                        case .featured:
                            feedsInformation.featuredState = .failed(state)
                        case .family:
                            feedsInformation.familyState = .failed(state)
                        }
                        dependencies.toastManager.show(message: message, type: .error)
                    }
                case .cancelled:
                    break
                }
            }
        }
    }
    
    func openDetails(_ type: feedType, for id: Int) {
        switch type {
        case .plant:
            router.push(.plantDetails(String(id)))
        case .family:
            guard case .loaded(let section) = feedsInformation.familyState,
                  let family = section.items.first(where: { $0.id == id }) else {
                return
            }
            let info = FamilyInfoScreenModel.init(id: String(family.id), name: family.name, slug: family.slug, division: family.division)
            router.push(.familyDetails(info))

        }
    }
    
    func openSeeAll(for type: feedType) {
        switch type {
        case .plant:
            router.push(.search)
        case .family:
            router.push(.seeAll(.family))
        }
    }
}

