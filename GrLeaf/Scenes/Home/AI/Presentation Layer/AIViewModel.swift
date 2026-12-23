//
//  AIViewModel.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import ImageIO
import PhotosUI
import SwiftUI
import UIComponentsKit

@MainActor
@Observable
final class AIViewModel {    
    var draft = ""
    var attachment: UIImage?
    private let chat: PlantChatUseCase
    private let alertManager: AlertManager
    private var sendTask: Task<Void, Never>?
    var tapOptions: Bool = false
    init(chat: PlantChatUseCase,
         alertManager: AlertManager) {
        self.chat = chat
        self.alertManager = alertManager
    }

    var messages: [ChatMessage] { chat.messages }
    var isAnswering: Bool { chat.isAnswering }
    var presentCamera: Bool = false
    var presentPhotoPicker: Bool = false
    var photoItem: PhotosPickerItem? = nil

    
    var canSend: Bool {
        !isAnswering && (attachment != nil || !trimmedDraft.isEmpty)
    }

    private var trimmedDraft: String {
        draft.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    func send() {
        guard canSend else { return }

        let photo: ChatPhoto?
        if let attachment {
            guard let image = attachment.cgImage else {
                showError("The selected photo could not be opened.")
                return
            }
            photo = ChatPhoto(image: image, orientation: attachment.attachmentOrientation)
        } else {
            photo = nil
        }

        let question = trimmedDraft.isEmpty
            ? String(localized: "What can you tell me about this plant?")
            : trimmedDraft
        draft = ""
        attachment = nil

        sendTask = Task { [weak self] in
            guard let self else { return }
            do {
                try await chat.send(question, photo: photo)
            } catch {
                guard !Task.isCancelled else { return }
                alertManager.showError(error)
            }
            if !Task.isCancelled {
                sendTask = nil
            }
        }
    }

    func resetConversation() {
        sendTask?.cancel()
        sendTask = nil
        chat.resetConversation()
        draft = ""
        attachment = nil
        photoItem = nil
    }
    
    func loadPhoto(_ item: PhotosPickerItem) async {
        do {
            let data = try await item.loadTransferable(type: Data.self)
            try Task.checkCancellation()
            guard let data, let image = UIImage(data: data) else {
                showError("The selected photo could not be opened.")
                return
            }
            self.attachment = image
        } catch {
            guard !Task.isCancelled else { return }
            showError("The selected photo could not be loaded.")
        }
    }
    
    func openCamera() async {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            alertManager.showAlert(
                title: "Camera Unavailable",
                message: "This device has no available camera. Choose a photo from your library.",
                actions: [
                    .init("Choose Photo") { [weak self] in
                        self?.presentPhotoPicker = true
                    },
                    .init("Cancel", role: .cancel)
                ]
            )
            return
        }

        let isAuthorized = switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized: true
        case .notDetermined: await AVCaptureDevice.requestAccess(for: .video)
        default: false
        }

        guard isAuthorized else {
            alertManager.showAlert(
                title: "Camera Access Needed",
                message: "Allow camera access in Settings or choose a photo from your library.",
                actions: [
                    .init("Choose Photo") { [weak self] in
                        self?.presentPhotoPicker = true
                    },
                    .init("Cancel", role: .cancel)
                ]
            )
            return
        }

        presentCamera = true
    }
    
    func selectStarter(_ starter: ChatPredefnedPrompt) {
        draft = starter.prompt
        if starter == .identify && attachment == nil {
            tapOptions = true
        }
    }
    
    func handlePhotoSelection() async {
        guard let item = photoItem else { return }

        await loadPhoto(item)

        guard !Task.isCancelled, photoItem == item else {
            return
        }

        photoItem = nil
    }
    
    private func showError(_ message: String) {
        alertManager.showAlert(message: message)
    }
    
    
}

private extension UIImage {
    var attachmentOrientation: CGImagePropertyOrientation {
        switch imageOrientation {
        case .up: .up
        case .upMirrored: .upMirrored
        case .down: .down
        case .downMirrored: .downMirrored
        case .left: .left
        case .leftMirrored: .leftMirrored
        case .right: .right
        case .rightMirrored: .rightMirrored
        @unknown default: .up
        }
    }
}
