//
//  FamilySectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/06/2026.
//

import Foundation
import SwiftUI
public struct FamilySectionModel<Item: Hashable> {
    let sectionTitle: String
    let buttonTitle: String?
    public var items: [Item]
    let rows: [GridItem]
    let spacing: CGFloat
    public init(sectionTitle: String,
                buttonTitle: String? = nil,
                items: [Item],
                rows: [GridItem],
                spacing: CGFloat) {
        self.sectionTitle = sectionTitle
        self.buttonTitle = buttonTitle
        self.items = items
        self.rows = rows
        self.spacing = spacing
    }
}
