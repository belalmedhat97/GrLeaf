//
//  DefaultChipModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 27/08/2026.
//

import Foundation
public struct DefaultChipModel {
    let icon: String
    let text: String
    let style: ChipStyle
    public init(icon: String,
         text: String,
         style: ChipStyle = .primary) {
        self.icon = icon
        self.text = text
        self.style = style
    }
}
