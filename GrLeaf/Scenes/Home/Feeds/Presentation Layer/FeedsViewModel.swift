//
//  FeedsViewModel.swift
//  GrLeaf
//
//  Created by belal medhat on 25/05/2026.
//

import Foundation
import UIComponentsKit
import SwiftUI
@Observable
final class FeedsViewModel {

    var featuredSection: FeaturedSectionModel<FeaturedCardModel>
    var isLoading: Bool = false

    private let dependencies: FeedsDependencies
    init(_ dependencies: FeedsDependencies) {
        self.dependencies = dependencies
        featuredSection = self.dependencies.featuredSection
    }
        // MARK: - Public

        func loadFeed() async {
            isLoading = true
            do {
                let response = try await dependencies.plantsFeedsUseCase.getPlants()
                let plantCards: [FeaturedCardModel] = response.plants.map { plant in
                    let url = URL(string: plant.imageUrl)
                    return FeaturedCardModel(iconUrl: url, title: plant.commonName ?? "")
                }
                featuredSection.items = plantCards
                print(response)
                print("✅ Signup success:", response)
            } catch {
                ToastManager.shared.show(message: error.localizedDescription, type: .error)
            }
            isLoading = false
        }
    }
