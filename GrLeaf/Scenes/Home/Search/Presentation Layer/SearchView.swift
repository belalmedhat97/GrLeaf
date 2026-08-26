//
//  SeeAllView.swift
//  GrLeaf
//
//  Created by belal medhat on 03/08/2026.
//

import SwiftUI
import UIComponentsKit
struct SearchView: View {
    @State var viewModel: SearchViewModel
    init(_ viewModel: SearchViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    var body: some View {
        Pages.Screens.seeAll(viewModel.screenItems) { item in
            Molecules.Cards.featured(item)
                .frame(width: 300, height: 460)
                .onTapGesture {
                    viewModel.openDetails(for: item.id)
                }.onAppear {
                    Task {
                        await viewModel.onLoadMore(item.id)
                    }
                }
        }
    }
}

#Preview {
    let appContiner = AppContainer()
    let dependencies: SearchViewDependencies = SearchViewDependenciesImpl( appContainer: appContiner)
    SearchView(.init(dependencies))
}
