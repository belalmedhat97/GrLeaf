//
//  AlertModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/09/2026.
//


import SwiftUI

public struct UIAppAlert: Identifiable {

    public let id = UUID()
    public let title: String
    public let message: String?
    public let buttons: [Button]

    public init(
        title: String,
        message: String? = nil,
        buttons: [Button] = []
    ) {
        self.title = title
        self.message = message
        self.buttons = buttons
    }

    public struct Button: Identifiable {

        public let id = UUID()
        public let title: String
        public let style: Style
        public let action: () -> Void

        public init(
            title: String,
            style: Style = .normal,
            action: @escaping () -> Void = {}
        ) {
            self.title = title
            self.style = style
            self.action = action
        }
    }

    public enum Style {
        case normal
        case cancel
        case destructive
    }
}

// MARK: - View

public extension View {

    func uiAlert(
        _ alert: Binding<UIAppAlert?>
    ) -> some View {
        modifier(
            UIAppAlertModifier(alert: alert)
        )
    }
}

// MARK: - Modifier

private struct UIAppAlertModifier: ViewModifier {

    @Binding var alert: UIAppAlert?

    func body(content: Content) -> some View {
        content
            .alert(
                alert?.title ?? "",
                isPresented: isPresented
            ) {
                ForEach(
                    Array(alert?.buttons.enumerated() ?? [].enumerated()),
                    id: \.offset
                ) { _, button in
                    SwiftUI.Button(
                        button.title,
                        role: buttonRole(for: button.style)
                    ) {
                        button.action()
                        alert = nil
                    }
                }
            } message: {
                if let message = alert?.message {
                    SwiftUI.Text(message)
                }
            }
    }

    private var isPresented: Binding<Bool> {
        Binding(
            get: {
                alert != nil
            },
            set: { isPresented in
                if !isPresented {
                    alert = nil
                }
            }
        )
    }

    private func buttonRole(
        for style: UIAppAlert.Style
    ) -> SwiftUI.ButtonRole? {
        switch style {
        case .normal:
            nil
        case .cancel:
            .cancel
        case .destructive:
            .destructive
        }
    }
}
