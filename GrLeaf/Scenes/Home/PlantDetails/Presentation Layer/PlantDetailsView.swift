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
        .toast(ToastManager.shared.toast)
        .toolbar {
            if case .loaded = viewModel.state {
                PlantDetailActions(
                    isSaved: viewModel.isSaved,
                    isUpdating: viewModel.isUpdatingFavorite,
                    shareText: viewModel.shareText,
                    onToggleFavorite: {
                        Task {
                            await viewModel.toggleFavorite()
                        }
                    }
                )
            }
        }
    }
}

// MARK: - PREVIEW PROVIDER
struct PlantDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        PlantDetailsView(.init(PlantDetailsDependenciesImpl(appContainer: AppContainer(), id: "225420")))
    }
}
