//
//  SearchInputFieldModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 28/04/2026.
//

import Foundation
@Observable
public final class SearchInputFieldModel {
    let placeholder: String
    public var text: String
    let style: BasicInputFieldStyles
    public var onTextChanged: ((_ text: String) -> Void)
    public init(placeholder: String,
                text: String,
                style: BasicInputFieldStyles,
                onTextChanged: @escaping ((_ text: String) -> Void) = { _ in }) {
        self.placeholder = placeholder
        self.text = text
        self.style = style
        self.onTextChanged = onTextChanged
    }
    
    public func clear() {
        text = ""
        onTextChanged("")
    }
}
