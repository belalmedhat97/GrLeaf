//
//  PlantDetails.swift
//  GrLeaf
//
//  Created by belal medhat on 14/07/2026.
//

import SwiftUI
import UIComponentsKit
struct PlantDetailsView: View {
    @State private var chatSession: PlantChatSession?
    private let viewModel: PlantDetailsViewModel
    init(_ viewModel: PlantDetailsViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        Pages.Screens.plant(
            viewModel.state,
            showsActions: viewModel.showsPlantActions,
            isSaved: viewModel.isSaved,
            isUpdating: viewModel.isUpdatingFavorite,
            shareText: viewModel.shareText,
            onToggleFavorite: { Task { await viewModel.toggleFavorite() } }
        ) {
            if let name = viewModel.uiMapper.details?.plant.scientificName {
                chatSession = PlantChatSession(plantName: name)
            }
        }
        .sheet(item: $chatSession) { session in
            AIView(session.viewModel)
                .alertHost(session.alertManager)
                .presentationDragIndicator(.visible)
        }
        .task {
            await viewModel.getDetails()
        }
        .toast(viewModel.toast)
    }
}

@MainActor
private struct PlantChatSession: Identifiable {
    let id = UUID()
    let alertManager = AlertManager()
    let viewModel: AIViewModel

    init(plantName: String) {
        viewModel = AIViewModel(
            chat: PlantChatUseCase(repository: ChatManager(assistant: AIAssistantManager())),
            alertManager: alertManager
        )
        viewModel.draft = String(localized: "What can you tell me about \(plantName)?")
    }
}

// MARK: - PREVIEW PROVIDER
struct PlantDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        PlantDetailsView(.init(PlantDetailsDependenciesImpl(appContainer: AppContainer(), id: "225420")))
    }
}
