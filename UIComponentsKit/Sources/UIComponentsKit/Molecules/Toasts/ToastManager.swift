//
//  ToastManager.swift
//  UIComponentsKit
//
//  Created by belal medhat on 09/06/2026.
//

import SwiftUI

// Coordinates presentation of toast molecules.

// The styling categories for your toasts
public enum ToastType {
    case success
    case error
    case info

    var icon: ImageResource {
        switch self {
        case .success: return .checkmarkCircleFill
        case .error: return .xmarkOctagon
        case .info: return .inboxGreen
        }
    }

    var fontColor: Color {
        switch self {
        case .success, .info: return .white
        case .error: return .red
        }
    }
    
    var iconColor: Color {
        switch self {
        case .success: return .green
        case .info: return .yellow
        case .error: return .red
        }
    }

    var haptic: UINotificationFeedbackGenerator.FeedbackType {
        switch self {
        case .success: return .success
        case .error: return .error
        case .info: return .warning
        }
    }
}

@MainActor
@Observable
public final class ToastManager {

    public static let shared = ToastManager()

    public var toast = BasicToastModel()

    private var dismissTask: Task<Void, Never>?

    private init() {}

    public func show(
        message: String,
        type: ToastType,
        duration: Duration = .seconds(3)
    ) {

        // Same toast already visible?
        if toast.isShowing,
           toast.text == message,
           toast.type == type {

            restartDismissTimer(duration: duration)
            return
        }

        dismissTask?.cancel()

        let newToast = BasicToastModel(
            text: message,
            type: type
        )

        newToast.isShowing = true

        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
            toast = newToast
        }

        restartDismissTimer(duration: duration)
    }

    public func hide() {
        dismissTask?.cancel()

        withAnimation(.easeInOut(duration: 0.25)) {
            toast.isShowing = false
        }
    }

    private func restartDismissTimer(
        duration: Duration
    ) {
        dismissTask?.cancel()

        dismissTask = Task { @MainActor [weak self] in
            try? await Task.sleep(for: duration)

            guard !Task.isCancelled else {
                return
            }

            withAnimation(.easeInOut(duration: 0.25)) {
                self?.toast.isShowing = false
            }
        }
    }
}
