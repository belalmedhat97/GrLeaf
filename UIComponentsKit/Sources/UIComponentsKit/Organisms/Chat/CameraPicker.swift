//
//  AICameraPicker.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI
import UIKit

struct CameraPicker: UIViewControllerRepresentable {
    let onPick: (UIImage) -> Void
    let onDismiss: () -> Void

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ picker: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(picker: self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        private let picker: CameraPicker

        init(picker: CameraPicker) {
            self.picker = picker
        }

        func imagePickerController(
            _ controller: UIImagePickerController,
            didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
        ) {
            if let image = info[.originalImage] as? UIImage {
                picker.onPick(image)
            }
            picker.onDismiss()
        }

        func imagePickerControllerDidCancel(_ controller: UIImagePickerController) {
            picker.onDismiss()
        }
    }
}
