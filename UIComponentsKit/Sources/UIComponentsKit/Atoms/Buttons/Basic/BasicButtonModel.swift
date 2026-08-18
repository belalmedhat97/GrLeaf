//
//  NormalButtonModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
public final class BasicButtonModel {
    let title: String
    let style: ButtonStyles
    let alignment: Alignment
    public init(title: String,
                style: ButtonStyles,
                alignment: Alignment = .center) {
        self.title = title
        self.style = style
        self.alignment = alignment
    }
}
