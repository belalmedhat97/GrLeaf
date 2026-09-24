//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 27/08/2026.
//

import SwiftUI
public struct LocationCardModel {
    let chip: DefaultChipModel
    let header: BasicHeaderModel
    let button: BasicButtonModel
    let background: ImageResource
    let onButtonTap: () -> Void
    public init(chip: DefaultChipModel,
                header: BasicHeaderModel,
                button: BasicButtonModel,
                background: ImageResource,
                onButtonTap: @escaping () -> Void) {
        self.chip = chip
        self.header = header
        self.button = button
        self.background = background
        self.onButtonTap = onButtonTap
    }
}
