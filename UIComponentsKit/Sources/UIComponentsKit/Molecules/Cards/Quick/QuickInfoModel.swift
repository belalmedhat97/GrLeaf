//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/07/2026.
//

import Foundation
public struct QuickInfoModel {
    let title: String
    let value: String
    let systemIcon: String
    public init(title: String, value: String, systemIcon: String) {
        self.title = title
        self.value = value
        self.systemIcon = systemIcon
    }
}
