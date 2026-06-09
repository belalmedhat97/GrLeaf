//
//  FeedsView.swift
//  GrLeaf
//
//  Created by belal medhat on 25/03/2026.
//

import SwiftUI
import UIComponentsKit
struct FeedsView: View {
    @Bindable private var viewModel: FeedsViewModel
    init(_ viewModel: FeedsViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Organisms.Sections.featured(viewModel.featuredSection) { item in
            Molecules.Cards.featured(item)
                .frame(width: 200, height: 300)
        }
        .loader(viewModel.isLoading)
        .toast(ToastManager.shared.toast)
        .task {
                await viewModel.loadFeed()
        }
    }
}

#Preview {
    let container = AppContainer()
    FeedsView(.init(FeedsDependenciesImpl(client: container.client)))
    
}
