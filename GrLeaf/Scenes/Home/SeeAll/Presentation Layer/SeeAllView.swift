//
//  SeeAllView.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import SwiftUI
import UIComponentsKit
struct SeeAllView: View {
    @State var viewModel: SeeAllViewModel
    init(_ viewModel: SeeAllViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    var body: some View {
        ZStack {
            switch viewModel.content {
            case .plants(let page):
                Pages.Screens.seeAll(page) { item in
                    Molecules.Cards.featured(item)
                        .onTapGesture {
                            viewModel.openDetails(.plant, for: item.id)
                        }.onAppear {
                            Task {
                                await viewModel.onLoadMore(item.id)
                            }
                        }
                }
            case .families(let page):
                Pages.Screens.seeAll(page) { item in
                    Molecules.Cards.family(item)
                        .onTapGesture {
                            viewModel.openFamilyDetails(item)
                        }.onAppear {
                            Task {
                                await viewModel.onLoadMore(item.id)
                            }
                        }
                }
            case .genera(let page):
                Pages.Screens.seeAll(page) { item in
                    Molecules.Cards.genus(item)
                        .onTapGesture {
                            viewModel.openGenusDetails(item)
                        }.onAppear {
                            Task {
                                await viewModel.onLoadMore(item.id)
                            }
                        }
                }
            case .continents(let page):
                Pages.Screens.seeAll(page) { continent in
                    Molecules.Cards.continent(continent) {
                        viewModel.openContinentDetails(continent)
                    }
                }
            }
        }
    }
}

#Preview {
    let appContiner = AppContainer()
    let dependencies: SeeAllViewDependencies = SeeAllViewDependenciesImpl(type: .family, appContainer: appContiner)
    SeeAllView(.init(dependencies))
}
