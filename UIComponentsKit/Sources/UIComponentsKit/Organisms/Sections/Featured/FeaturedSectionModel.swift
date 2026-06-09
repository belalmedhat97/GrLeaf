//
//  FeaturedSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/05/2026.
//

import SwiftUI
public final class FeaturedSectionModel<Item: Hashable> {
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
