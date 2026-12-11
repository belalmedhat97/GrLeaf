//
//  BasicLabelModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 26/12/2025.
//

import SwiftUI

public final class BasicLabelModel {
    public let text: String
    public let style: LabelStyles
    public let isMultiline: Bool
    public let multilineTextAlignment: TextAlignment

    public init(
        text: String,
        style: LabelStyles,
        isMultiline: Bool = false,
        multilineTextAlignment: TextAlignment = .center
    ) {
        self.text = text
        self.style = style
        self.isMultiline = isMultiline
        self.multilineTextAlignment = multilineTextAlignment
    }
}

