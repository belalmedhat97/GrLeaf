//
//  FeedsViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI

enum FeedsResult {
    case plantPerDay(PerDaySectionModel)
    case features([FeaturedCardModel])
    case family([FamilyCardModel])
    case error(String)
    case cancelled
}

@Observable
final class FeedsViewModel {
    enum feedType {
        case plant
        case family
    }
    var plantPerDaySection: PerDaySectionModel?
    var featuredSection: FeaturedSectionModel<FeaturedCardModel>?
    var familySection: FamilySectionModel<FamilyCardModel>?
    private var feedTask: Task<Void, Never>?
    
    var isLoading: Bool = false
    private let dependencies: FeedsDependencies
    var router: MainTabViewRouter

    init(_ dependencies: FeedsDependencies) {
        self.dependencies = dependencies
        self.router = dependencies.router
    }
    // MARK: - Public
    
    private func loadFeatured() async throws -> [FeaturedCardModel] {
        let weekOfYear = Calendar.current.component(.weekOfYear, from: Date())
        let response = try await dependencies.plantsFeedsUseCase.getPlants(query: .init(page: weekOfYear))
        let featuredPlantCards: [FeaturedCardModel] = response.plants.map { plant in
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
        guard familySection == nil,
              featuredSection == nil,
              plantPerDaySection == nil else { return }
        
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
                self.isLoading = true
            }
            
            await self.performLoadFeeds()
            
            await MainActor.run {
                self.isLoading = false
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
                    return .error("loading families failed")
                }
            }
            
            group.addTask {
                do {
                    return .features(try await self.loadFeatured())
                } catch is CancellationError {
                    return .cancelled
                } catch {
                    return .error("loading featured failed")
                }
            }
            
            group.addTask {
                do {
                    return .plantPerDay(try await self.loadPlantPerDay())
                } catch is CancellationError {
                    return .cancelled
                } catch {
                    return .error("loading plant failed")
                }
            }
            
            for await result in group {
                switch result {
                case .family(let value):
                    await MainActor.run {
                        familySection = .init(sectionTitle: "Families",
                                              buttonTitle: "See All",
                                              items: value,
                                              rows: [GridItem(.fixed(100))],
                                              spacing: 16)
                    }
                case .features(let value):
                    await MainActor.run {
                        featuredSection = .init(sectionTitle: "Featured",
                                                buttonTitle: "See All",
                                                items: value,
                                                rows: [GridItem(.fixed(500))],
                                                spacing: 16)
                    }
                case .plantPerDay(let value):
                    await MainActor.run {
                        plantPerDaySection = value
                    }
                case .error(let message):
                    ToastManager.shared.show(message: message, type: .error)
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
            guard let family = familySection?.items.filter({ $0.id == id }).first else { return }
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

