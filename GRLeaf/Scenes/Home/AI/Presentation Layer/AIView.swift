//
//  AIView.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import AVFoundation
import SwiftUI
import UIComponentsKit
import UIKit
import PhotosUI

struct AIView: View {
    @State private var viewModel: AIViewModel
    init(_ viewModel: AIViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        Pages.Screens.chat(
            messages: viewModel.messages.map(\.presentation),
            isAnswering: viewModel.isAnswering,
            draft: $viewModel.draft,
            attachment: viewModel.attachment.map { Image(uiImage: $0) },
            canSend: viewModel.canSend,
            tapOptions: $viewModel.tapOptions,
            onNewConversation: viewModel.resetConversation,
            onSelect: viewModel.selectStarter,
            onPressCamera: { Task { await viewModel.openCamera() } },
            onPressPhotoLibrary: { viewModel.presentPhotoPicker = true },
            onRemovePhoto: { viewModel.attachment = nil },
            onSend: { viewModel.send() }
        )
        .photosPicker(isPresented: $viewModel.presentPhotoPicker,
                      selection: $viewModel.photoItem,
                      matching: .images)
        .task(id: viewModel.photoItem) {
            await viewModel.handlePhotoSelection()
        }
        .fullScreenCover(isPresented: $viewModel.presentCamera) {
            Pages.Sheets.camera { image in
                viewModel.photoItem = nil
                viewModel.attachment = image
            } onDismiss: {
                viewModel.presentCamera = false
            }
        }
    }
}

#Preview {
    let appContainer = AppContainer()
    AIView(
        AIViewModel(
            chat: PlantChatUseCase(
                repository: ChatManager(assistant: AIAssistantManager())
            ),
            alertManager: appContainer.alertManager
        )
    )
    .alertHost(appContainer.alertManager)
}
