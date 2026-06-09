//
//  HomeTabView.swift
//  GrLeaf
//
//  Created by belal medhat on 23/04/2026.
//

import SwiftUI
import NetworkKit
struct HomeTabView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                FeedsView(.init(plantsFeedsUseCase: getUseCase()))
            }
            Tab("Messages", systemImage: "message") {
                FeedsView(.init(plantsFeedsUseCase: getUseCase()))
            }
            // You can use integers:
            Tab("Settings", systemImage: "gear") {
                FeedsView(.init(plantsFeedsUseCase: getUseCase()))
            }
        }
    }
    
    func getUseCase() -> PlantsFeedUseCase {
        let networkManager = RequestManager(client: ApiClient())
        let repo = PlantsFeedRepositoryImpl(provider: networkManager)
        let useCase = PlantsFeedUseCaseImpl(plantsFeedRepository: repo)
        return useCase
    }
}

#Preview {
    HomeTabView()
}
