//
//  FeedsView.swift
//  GrLeaf
//
//  Created by belal medhat on 25/03/2026.
//

import SwiftUI
import NetworkKit
import UIComponentsKit

struct FeedsView: View {
    @Bindable private var viewmodel: FeedsViewModel
    init(_ viewmodel: FeedsViewModel) {
        self.viewmodel = viewmodel
    }
    var body: some View {
        Organisms.Sections.featured(viewmodel.featuredSection) { item in
            Molecules.Cards.featured(item)
            .frame(width: 200, height: 300)
        }.task {
            await viewmodel.loadFeed()
        }
    }
}

#Preview {
    let client = ApiClient()
    let networkManager = RequestManager(client: client)
    let repo = PlantsFeedRepositoryImpl(provider: networkManager)
    let useCase = PlantsFeedUseCaseImpl(plantsFeedRepository: repo)

    FeedsView(.init(plantsFeedsUseCase: useCase))
}
