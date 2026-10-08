//
//  GeographySelectionChipModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//

import Foundation
struct GeographySelectionChipModel {
    let title: String
    let icon: String?
    let isSelected: Bool
    let action: () -> Void

    init(title: String,
         icon: String? = nil,
         isSelected: Bool,
         action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.isSelected = isSelected
        self.action = action
    }
}
