//
//  VerticalGrid.swift
//  UIComponentsKit
//
//  Created by belal medhat on 24/05/2026.
//

import SwiftUI

struct VerticalGrid<Item: Hashable, Cell: View>: View {
    let items: [Item]
    let columns: [GridItem]
    let spacing: CGFloat
    let cell: (Item) -> Cell

    init(items: [Item],
         columns: [GridItem],
         spacing: CGFloat,
         @ViewBuilder cell: @escaping (Item) -> Cell) {
        self.items = items
        self.columns = columns
        self.spacing = spacing
        self.cell = cell
    }
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVGrid(columns: columns, spacing: spacing) {
                ForEach(items, id: \.self) { item in
                    cell(item)
                }
            }
            .padding(.vertical, Tokens.Layout.padding(.sixteen))
        }
    }
}

#Preview {
    VerticalGrid(items: Array(1...20),
                 columns: [GridItem(.adaptive(minimum: 250, maximum: 350), spacing: 16)],
                   spacing: 32) { item in
        FeaturedCard(.init(id: 1,
                           iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                           title: "Monstera Deliciosa"))
        .frame(height: 450)
    }
}
