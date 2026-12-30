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
        @Bindable var model = viewModel
        
        VStack(spacing: 0) {
            PlantChatHeader {
                viewModel.resetConversation()
            }
            switch viewModel.messages.isEmpty {
            case true:
                ChatWelcomeView { prompt in
                    viewModel.selectStarter(prompt)
                }
            case false:
                PlantChatThread(messages: viewModel.messages,
                                isAnswering: viewModel.isAnswering)
            }
            ChatComposer(
                placeholder: "Ask GRLeaf AI…",
                draft: $model.draft,
                attachment: viewModel.attachment.map { Image(uiImage: $0) },
                canSend: viewModel.canSend,
                tapOptions: $viewModel.tapOptions,
                onPressCamera: { Task { await viewModel.openCamera() } },
                onPressPhotoLibrary: { viewModel.presentPhotoPicker = true },
                onRemovePhoto: { viewModel.attachment = nil },
                onSend: { viewModel.send() }
            )
        }
        .foregroundStyle(ChatColors.accent)
        .background(.background)
        .photosPicker(isPresented: $viewModel.presentPhotoPicker,
                      selection: $viewModel.photoItem,
                      matching: .images)
        .task(id: viewModel.photoItem) {
            await viewModel.handlePhotoSelection()
        }
        .fullScreenCover(isPresented: $viewModel.presentCamera) {
            CameraPicker { image in
                viewModel.photoItem = nil
                viewModel.attachment = image
            } onDismiss: {
                viewModel.presentCamera = false
            }
            .ignoresSafeArea()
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
