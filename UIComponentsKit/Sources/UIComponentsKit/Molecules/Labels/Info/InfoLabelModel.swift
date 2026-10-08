//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/03/2026.
//

import SwiftUI

// Model for the composed info-label molecule.
public struct InfoLabelModel: Identifiable {
    public var id = UUID()
    let icon: RoundedImageModel?
    let title: String
    let subtitle: String
    let titleStyle: LabelStyles
    let subtitleStyle: LabelStyles
    public init(icon: RoundedImageModel? = nil, title: String, subtitle: String, titleStyle: LabelStyles, subtitleStyle: LabelStyles) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.titleStyle = titleStyle
        self.subtitleStyle = subtitleStyle
    }
}
