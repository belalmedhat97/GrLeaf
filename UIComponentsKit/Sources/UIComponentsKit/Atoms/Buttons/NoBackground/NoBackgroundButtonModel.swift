//
//  NoBackgroundButtonModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/01/2026.
//

import Foundation
import Combine
public final class NoBackgroundButtonModel {
    let title: String
    let style: noBackgroundButtonStyles
    public let onTap = PassthroughSubject<Void, Never>()
    public init(title: String,
                style: noBackgroundButtonStyles) {
        self.title = title
        self.style = style
    }
}
