//
//  AlertManager.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/12/2026.
//

import Foundation
import SwiftUI

public extension EnvironmentValues {
    @Entry var alertManager: AlertManager? = nil
}

@MainActor
@Observable
public final class AlertManager {

    // MARK: - State

    public var alert: AlertModel?

    public var isPresented: Bool {
        alert != nil
    }

    public init() {}

    // MARK: - Presentation

    public func showAlert(
        title: LocalizedStringResource = "Error",
        message: String,
        actions: [AlertAction]? = nil
    ) {
        alert = AlertModel(
            title: title,
            message: message,
            actions: actions ?? [.init("OK")]
        )
    }

    public func showError(
        _ error: Error,
        title: LocalizedStringResource = "Error",
        actions: [AlertAction]? = nil
    ) {
        showAlert(title: title, message: error.localizedDescription, actions: actions)
    }

    // MARK: - Dismissal

    public func dismiss(id: UUID? = nil) {
        if let id, alert?.id != id { return }
        alert = nil
    }
}
