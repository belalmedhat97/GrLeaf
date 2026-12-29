//
//  AIViewModel.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import AVFoundation
import PhotosUI
import SwiftUI
import UIComponentsKit

@MainActor
@Observable
final class AIViewModel {
    var draft = ""
    var attachment: UIImage?
    private(set) var messages: [ChatMessage] = []
    private(set) var isAnswering = false

    private let chat: PlantChatUseCase
    private let alertManager: AlertManager
    @ObservationIgnored private var sendTask: Task<Void, Never>?
    @ObservationIgnored private var requestToken = 0

    var tapOptions: Bool = false
    var presentCamera: Bool = false
    var presentPhotoPicker: Bool = false
    var photoItem: PhotosPickerItem? = nil

    init(chat: PlantChatUseCase,
         alertManager: AlertManager) {
        self.chat = chat
        self.alertManager = alertManager
    }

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
            guard let data = attachment.jpegData(compressionQuality: 0.9) else {
                showError("The selected photo could not be opened.")
                return
            }
            photo = ChatPhoto(data: data, orientation: attachment.chatPhotoOrientation)
        } else {
            photo = nil
        }

        let question = trimmedDraft.isEmpty
            ? String(localized: "What can you tell me about this plant?")
            : trimmedDraft
        draft = ""
        attachment = nil

        requestToken += 1
        let token = requestToken
        messages.append(ChatMessage(text: question, photo: photo, role: .user))
        isAnswering = true

        sendTask = Task { [weak self] in
            guard let self else { return }
            defer {
                if self.requestToken == token {
                    self.isAnswering = false
                    self.sendTask = nil
                }
            }
            do {
                let answer = try await chat.send(question, photo: photo)
                guard !Task.isCancelled, self.requestToken == token else { return }
                self.messages.append(ChatMessage(text: answer, role: .assistant))
            } catch is CancellationError {
                return
            } catch {
                guard !Task.isCancelled, self.requestToken == token else { return }
                alertManager.showError(error)
            }
        }
    }

    func resetConversation() {
        requestToken += 1
        sendTask?.cancel()
        sendTask = nil
        chat.resetConversation()
        isAnswering = false
        messages = []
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
    var chatPhotoOrientation: ChatPhotoOrientation {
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
