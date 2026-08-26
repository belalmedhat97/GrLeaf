//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/08/2026.
//

import Foundation
public struct ViewStateModel {
    let title: String
    let body: String
    let icon: StateImageModel
    public init(title: String,
         body: String,
         icon: StateImageModel) {
        self.title = title
        self.body = body
        self.icon = icon
    }
}
