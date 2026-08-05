//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/08/2026.
//

import Foundation
public struct SeeAllHeaderModel {
    let title: BasicLabelModel
    let itemsAvailable: BasicLabelModel
    let searchField: SearchInputFieldModel
    public init(title: BasicLabelModel, itemsAvailable: BasicLabelModel, searchField: SearchInputFieldModel) {
        self.title = title
        self.itemsAvailable = itemsAvailable
        self.searchField = searchField
    }
}
