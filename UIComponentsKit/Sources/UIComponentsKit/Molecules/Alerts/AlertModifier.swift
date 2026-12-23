//
//  AlertModifier.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/12/2026.
//

import SwiftUI

public struct AlertModifier: ViewModifier {

    // MARK: - Dependencies

    private let manager: AlertManager

    public init(manager: AlertManager) {
        self.manager = manager
    }

    // MARK: - Body

    public func body(content: Content) -> some View {
        content
            .alert(
                Text(manager.alert?.title ?? "Error"),
                isPresented: isPresented,
                presenting: manager.alert
            ) { alert in
                ForEach(alert.actions) { action in
                    Button(role: action.role) {
                        action.action()
                    } label: {
                        Text(action.title)
                    }
                }
            } message: { alert in
                Text(alert.message)
            }
    }

    // MARK: - Binding

    private var isPresented: Binding<Bool> {
        let id = manager.alert?.id
        return Binding(
            get: {
                manager.isPresented
            },
            set: { presented in
                if !presented {
                    manager.dismiss(id: id)
                }
            }
        )
    }
}

public extension View {

    func alertHost(_ manager: AlertManager) -> some View {
        modifier(AlertModifier(manager: manager))
            .environment(\.alertManager, manager)
    }
}
