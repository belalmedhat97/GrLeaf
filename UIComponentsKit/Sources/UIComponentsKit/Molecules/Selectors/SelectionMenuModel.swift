//
//  SelectionMenuModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation

public struct SelectionMenuOption: Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String

    public init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}
