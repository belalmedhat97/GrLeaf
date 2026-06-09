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
}

struct FeedsDependenciesImpl: FeedsDependencies {
    var plantsFeedsUseCase: PlantsFeedUseCase {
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

    private var provider: RequestManager
    init(client: NetworkClient) {
        self.provider = .init(client: client)
    }
}
