//
//  FeedsView.swift
//  GrLeaf
//
//  Created by belal medhat on 25/03/2026.
//

import SwiftUI
import UIComponentsKit
struct FeedsView: View {
    @State private var viewModel: FeedsViewModel
    @State private var factory: FeedsUIViewFactory

    init(_ viewModel: FeedsViewModel,
         factory: FeedsUIViewFactory) {
        self.viewModel = viewModel
        self.factory = factory
    }
    var body: some View {
        NavigationStack(path: $viewModel.router.path) {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: Tokens.Layout.size(.sixteen)) {
                    if let plant = viewModel.plantPerDaySection {
                        Organisms.Sections.plant(plant)
                            .frame(maxWidth: .infinity, minHeight: 200)
                            .onTapGesture { viewModel.openDetails(.plant, for: plant.cardItem.id)
                            }
                    }
                    if let featured = viewModel.featuredSection {
                        Organisms.Sections.featured(featured) { item in
                            Molecules.Cards.featured(item)
                                .frame(width: 300, height: 460)
                                .onTapGesture { viewModel.openDetails(.plant, for: item.id) }
                        } onHeaderTap: {
                            viewModel.openSeeAll(for: .plant)
                        }
                    }
                    if let family = viewModel.familySection {
                        Organisms.Sections.family(family) { item in
                            Molecules.Cards.family(item)
                                .frame(maxWidth: .infinity, minHeight: 200)
                                .onTapGesture { viewModel.openDetails(.family, for: item.id) }
                        } onHeaderTap: {
                            viewModel.openSeeAll(for: .family)
                        }
                    }
                }
            }
        .padding(.top, Tokens.Layout.size(.sixteen))
            .toast(ToastManager.shared.toast)
            .skelton(viewModel.isLoading)
        .refreshable {
            await viewModel.loadFeeds()
        }
        .task {
            viewModel.loadFeedsIfNeeded()
        }
        .navigationDestination(for: FeedsRoutes.self) { screen in
            factory.makeScreen(screen)
        }
        .sheet(item: $viewModel.router.sheet) { sheet in
            factory.makeSheet(sheet)
                .presentationDragIndicator(.visible)
        }
        }
            
    }
}

#Preview {
    let container = AppContainer()
    FeedsView(.init(FeedsDependenciesImpl(appContainer: container)), factory: FeedsUIViewFactory(appContainer: container))
    
}
