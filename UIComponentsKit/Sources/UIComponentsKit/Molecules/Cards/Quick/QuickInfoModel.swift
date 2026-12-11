//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/07/2026.
//

import Foundation

// Model for the quick-info molecule.
public struct QuickInfoModel: Identifiable {
    public let id: UUID = UUID()
    let title: String
    let value: String
    let systemIcon: String
    public init(title: String, value: String, systemIcon: String) {
        self.title = title
        self.value = value
        self.systemIcon = systemIcon
    }
}
