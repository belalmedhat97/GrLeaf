//
//  SeeAllView.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import SwiftUI
import UIComponentsKit
struct SeeAllView: View {
    private let viewModel: SeeAllViewModel
    init(_ viewModel: SeeAllViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        ZStack {
            switch viewModel.content {
            case .plants(let page):
                Pages.Details.seeAll(page) { item in
                    Molecules.Cards.featured(item)
                        .frame(width: 300, height: 460)
                        .onTapGesture {
                            viewModel.openDetails(.plant, for: item.id)
                        }.onAppear {
                            Task {
                                await viewModel.onLoadMore(item.id)
                            }
                        }
                }
            case .families(let page):
                Pages.Details.seeAll(page) { item in
                    Molecules.Cards.family(item)
                        .onTapGesture {
                            viewModel.openDetails(.family, for: item.id)
                        }.onAppear {
                            Task {
                                await viewModel.onLoadMore(item.id)
                            }
                        }
                }
            }
        }
        .task {
            await viewModel.loadInformation()
        }
    }
}

#Preview {
    let appContiner = AppContainer()
    let dependencies: SeeAllViewDependencies = SeeAllViewDependenciesImpl(type: .family, appContainer: appContiner)
    SeeAllView(.init(dependencies))
}
