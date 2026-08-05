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
    var text: String
    let style: BasicInputFieldStyles
    var onSearch: ((_ text: String) -> Void)
    public init(placeholder: String, text: String,
         style: BasicInputFieldStyles,
         onSearch: @escaping ((_ text: String) -> Void) = { _ in }) {
        self.placeholder = placeholder
        self.text = text
        self.style = style
        self.onSearch = onSearch
    }
    
    func clear() {
        text = ""
    }
}
