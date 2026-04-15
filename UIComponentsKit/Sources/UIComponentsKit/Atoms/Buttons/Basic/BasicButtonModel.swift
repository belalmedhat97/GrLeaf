//
//  NormalButtonModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI
import Combine
public final class BasicButtonModel {
    let title: String
    let style: ButtonStyles
    public let onTap = PassthroughSubject<Void, Never>()
    public init(title: String,
                style: ButtonStyles) {
        self.title = title
        self.style = style
    }
}
