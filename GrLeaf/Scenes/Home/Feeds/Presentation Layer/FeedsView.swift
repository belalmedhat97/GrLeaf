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
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: Tokens.Layout.size(.sixteen)) {
                if let plant = viewModel.plantPerDaySection {
                    Organisms.Sections.plant(plant)
                        .frame(maxWidth: .infinity, minHeight: 200)
                }
                if let featured = viewModel.featuredSection {
                    Organisms.Sections.featured(featured) { item in
                        Molecules.Cards.featured(item)
                            .frame(width: 200, height: 300)
                    }
                }
                if let family = viewModel.familySection {
                    Organisms.Sections.family(family) { item in
                        Molecules.Cards.family(item)
                            .frame(maxWidth: .infinity, minHeight: 200)
                    }
                }
                if let family = viewModel.familySection {
                    Organisms.Sections.family(family) { item in
                        Molecules.Cards.family(item)
                            .frame(maxWidth: .infinity, minHeight: 200)
                    }
                }
                if let family = viewModel.familySection {
                    Organisms.Sections.family(family) { item in
                        Molecules.Cards.family(item)
                            .frame(maxWidth: .infinity, minHeight: 200)
                    }
                }
            }
        }.padding(.top, Tokens.Layout.size(.sixteen))
            .toast(ToastManager.shared.toast)

        .refreshable {
            await viewModel.loadFeeds()
        }
        .skelton(viewModel.isLoading)
        .task {
            viewModel.loadFeedsIfNeeded()
        }
    }
}

#Preview {
    let container = AppContainer()
    FeedsView(.init(FeedsDependenciesImpl(client: container.client)))
    
}
