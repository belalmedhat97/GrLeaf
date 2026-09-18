//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/09/2026.
//

import Foundation
public struct SectionHeaderModel {
    let title: String
    let buttonTitle: String?
    public init(title: String, buttonTitle: String? = nil) {
        self.title = title
        self.buttonTitle = buttonTitle
    }
}
