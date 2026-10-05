//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/09/2026.
//

import Foundation
public struct SectionHeaderModel {
    let title: String
    let subtitle: String?
    let buttonTitle: String?

    public init(
        title: String,
        subtitle: String? = nil,
        buttonTitle: String? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.buttonTitle = buttonTitle
    }
}
