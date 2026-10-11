//
//  PlantDetails.swift
//  GrLeaf
//
//  Created by belal medhat on 14/07/2026.
//

import SwiftUI
import UIComponentsKit
struct PlantDetailsView: View {
    private let viewModel: PlantDetailsViewModel
    @State private var isSaved = false
    init(_ viewModel: PlantDetailsViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        ZStack {
            switch viewModel.state {
            case .idle:
                EmptyView()
            case .loading:
                Atoms.Views.loader()
            case .loaded(let information):
                Pages.Screens.plant(information)
            case .failed:
                EmptyView()
            case .empty(_):
                EmptyView()
            }
        }
        .task {
            await viewModel.getDetails()
        }
        .toolbar {
            PlantDetailActions(
                isSaved: $isSaved,
                shareText: viewModel.shareText
            )
        }
    }
}

// MARK: - PREVIEW PROVIDER
struct PlantDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        PlantDetailsView(.init(PlantDetailsDependenciesImpl(appContainer: AppContainer(), id: "225420")))
    }
}
