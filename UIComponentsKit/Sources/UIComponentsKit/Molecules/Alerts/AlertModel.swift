//
//  AlertModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/12/2026.
//

import Foundation
import SwiftUI

public struct AlertAction: Identifiable {
    public let id = UUID()
    public let title: LocalizedStringResource
    public let role: ButtonRole?
    public let action: @MainActor () -> Void

    public init(
        _ title: LocalizedStringResource,
        role: ButtonRole? = nil,
        action: @escaping @MainActor () -> Void = {}
    ) {
        self.title = title
        self.role = role
        self.action = action
    }
}

public struct AlertModel: Identifiable {
    public let id = UUID()
    public let title: LocalizedStringResource
    public let message: String
    public let actions: [AlertAction]

    public init(
        title: LocalizedStringResource = "Error",
        message: String,
        actions: [AlertAction] = [.init("OK")]
    ) {
        self.title = title
        self.message = message
        self.actions = actions
    }
}
