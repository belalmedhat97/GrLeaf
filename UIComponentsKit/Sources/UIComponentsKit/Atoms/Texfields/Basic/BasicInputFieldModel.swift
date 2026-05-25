//
//  BasicInputFieldModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 06/01/2026.
//

import Foundation

@Observable
public final class BasicInputFieldModel {
    @ObservationIgnored
    let placeholder: String
    public var text: String
    @ObservationIgnored
    let style: BasicInputFieldStyles
    public init(
        placeholder: String,
        text: String,
        style: BasicInputFieldStyles,
    ) {
        self.placeholder = placeholder
        self.text = text
        self.style = style
    }
}
