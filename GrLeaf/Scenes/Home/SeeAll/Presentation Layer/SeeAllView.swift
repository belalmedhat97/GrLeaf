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
        ZStack{
            switch viewModel.state {
            case .idle:
                EmptyView()
            case .loading:
                Atoms.Views.loader()
            case .loaded(let info):
                switch info {
                case .plants(let model):
                    Pages.Details.seeAll(model) { item in
                        Molecules.Cards.featured(item)
                            .frame(width: 300, height: 460)
                    }
                case .families(let model):
                    Pages.Details.seeAll(model) { item in
                        Molecules.Cards.family(item)
                    }
                }
            case .failed(let error):
                EmptyView()
            }
        }.task {
            await viewModel.loadInformation()
        }
        
        
    }
}

#Preview {
    let appContiner = AppContainer()
    let dependencies: SeeAllViewDependencies = SeeAllViewDependenciesImpl(type: .family, client: appContiner.client)
    SeeAllView(.init(dependencies))
}
