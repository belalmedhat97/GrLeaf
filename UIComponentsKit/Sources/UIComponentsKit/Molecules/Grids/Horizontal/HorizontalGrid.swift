//
//  HorizontalGrid.swift
//  UIComponentsKit
//
//  Created by belal medhat on 24/05/2026.
//

import SwiftUI

struct HorizontalGrid<Item: Hashable, Cell: View>: View {
    let items: [Item]
    let rows: [GridItem]
    let spacing: CGFloat
    let cell: (Item) -> Cell

    init(items: [Item],
         rows: [GridItem],
         spacing: CGFloat,
         @ViewBuilder cell: @escaping (Item) -> Cell) {
        self.items = items
        self.rows = rows
        self.spacing = spacing
        self.cell = cell
    }
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHGrid(rows: rows, spacing: spacing) {
                ForEach(items, id: \.self) { item in
                    cell(item)
                }
            }
            .padding(.horizontal, Tokens.Layout.padding(.sixteen))
        }
    }
}

#Preview {
    HorizontalGrid(items: Array(1...20),
                   rows: [GridItem(.fixed(450))],
                   spacing: 16) { item in
        FeaturedCard(.init(id: 1,
                           iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                           title: "Monstera Deliciosa"))
        .frame(width: 300, height: 420)
    }
}
