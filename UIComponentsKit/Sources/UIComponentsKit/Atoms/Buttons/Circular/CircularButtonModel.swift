//
//  CircularButtonModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/06/2026.
//

import SwiftUI
struct CircularButtonModel {
    var action: () -> Void
    let image: Image
    init(action: @escaping () -> Void, image: Image) {
        self.action = action
        self.image = image
    }
}
