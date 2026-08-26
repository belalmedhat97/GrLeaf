//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/08/2026.
//

import Foundation
public struct SeeAllHeaderModel {
    let title: BasicLabelModel
    public var itemsAvailable: BasicLabelModel
    public init(title: BasicLabelModel, itemsAvailable: BasicLabelModel) {
        self.title = title
        self.itemsAvailable = itemsAvailable
    }
}
