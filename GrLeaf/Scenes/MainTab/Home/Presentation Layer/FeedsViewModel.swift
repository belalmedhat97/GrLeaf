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

    private let plantsFeedsUseCase: PlantsFeedUseCase
    var featuredSection: FeaturedSectionModel<FeaturedCardModel>
    var isLoading: Bool = false
    var toast: BasicToastModel

    init(plantsFeedsUseCase: PlantsFeedUseCase) {
        self.plantsFeedsUseCase = plantsFeedsUseCase
        self.toast = .init()
        featuredSection = .init(sectionTitle: "Featured",
                                buttonTitle: "See All",
                                items: [],
                                rows: [GridItem(.fixed(150))],
                                spacing: 16)
    }
        // MARK: - Public

        func loadFeed() async {
            isLoading = true
            do {
                let response = try await plantsFeedsUseCase.getPlants()
                let plantCards: [FeaturedCardModel] = response.plants.map { plant in
                    let url = URL(string: plant.imageUrl)
                    return FeaturedCardModel(iconUrl: url, title: plant.commonName ?? "")
                }
                featuredSection = .init(sectionTitle: "Featured",
                                        buttonTitle: "See All",
                                        items: plantCards,
                                        rows: [GridItem(.fixed(150))],
                                        spacing: 16)
                print(response)
                print("✅ Signup success:", response)
            } catch {
                showToast(message: error.localizedDescription, type: .error)
            }
            isLoading = false
        }
    
    private func showToast(message: String, type: ToastType) {
        toast.set(text: message, type: type)
        toast.isShowing = true

        Task {
            try? await Task.sleep(nanoseconds: 2_000_000_000)

            await MainActor.run {
                self.toast.isShowing = false
            }
        }
    }
    }
