//
//  FeedsDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 09/06/2026.
//

import Foundation
import UIComponentsKit
import NetworkKit
import SwiftUI
protocol FeedsDependencies {
    var plantsFeedsUseCase: PlantsFeedUseCase { get }
    var featuredSection: FeaturedSectionModel<FeaturedCardModel> { get }
    var familySection: FamilySectionModel<FamilyCardModel> { get }
    var plantPerDaySection: PerDaySectionModel { get }
    var router: MainTabViewRouter { get set }
}

struct FeedsDependenciesImpl: FeedsDependencies {
    var router: MainTabViewRouter
    
    var plantsFeedsUseCase: PlantsFeedUseCase {
        let provider = PlantsFeedProviderImpl(client: client)
        let repo = PlantsFeedRepositoryImpl(provider: provider)
        return PlantsFeedUseCaseImpl(plantsFeedRepository: repo)
    }
    
    var featuredSection: FeaturedSectionModel<FeaturedCardModel> {
        return .init(sectionTitle: "Featured",
                     buttonTitle: "See All",
                     items: [],
                     rows: [GridItem(.fixed(150))],
                     spacing: 16)
    }
    
    var familySection: FamilySectionModel<FamilyCardModel> {
        return .init(sectionTitle: "Families",
                     buttonTitle: "See All",
                     items: [],
                     rows: [GridItem(.fixed(100))],
                     spacing: 16)
    }

    var plantPerDaySection: PerDaySectionModel {
        return .init(sectionTitle: "✨ Plant of the day",
                     cardItem: (.init(id: 100,
                                      imageUrl: nil,
                                      commonName: "",
                                      scientificName: "",
                                      informaticList: [],
                                     addToFavAction: {})))
    }
    
    var client: NetworkClient
    init(appContainer: AppDependencies) {
        self.client = appContainer.client
        self.router = appContainer.tabRouter
    }
}
