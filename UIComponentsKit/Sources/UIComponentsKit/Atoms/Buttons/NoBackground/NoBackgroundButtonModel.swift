//
//  NoBackgroundButtonModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/01/2026.
//

import Foundation

public final class NoBackgroundButtonModel {
    let title: String
    let style: noBackgroundButtonStyles
    public var onTap: (() -> Void)?

    public init(title: String,
                style: noBackgroundButtonStyles,
                onTap: (() -> Void)? = nil) {
        self.title = title
        self.style = style
        self.onTap = onTap
    }
}
