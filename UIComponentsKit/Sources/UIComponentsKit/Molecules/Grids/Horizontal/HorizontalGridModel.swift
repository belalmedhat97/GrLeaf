//
//  HorizontalGridModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 24/05/2026.
//

import SwiftUI
final class HorizontalGridModel<Item: Hashable, Content: View> {
    let items: [Item]
    let rows: [GridItem]
    let spacing: CGFloat
    let cell: (Item) -> Content

    init(items: [Item],
         rows: [GridItem],
         spacing: CGFloat,
         cell: @escaping (Item) -> Content) {
        self.items = items
        self.rows = rows
        self.spacing = spacing
        self.cell = cell
    }
}
