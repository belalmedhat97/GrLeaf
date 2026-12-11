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
    let height: CGFloat
    let alignment: Alignment
    public init(title: String,
                style: ButtonStyles,
                height: CGFloat = 60,
                alignment: Alignment = .center) {
        self.title = title
        self.style = style
        self.height = height
        self.alignment = alignment
    }
}
