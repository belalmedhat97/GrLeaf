//
//  HorizontalGrid.swift
//  UIComponentsKit
//
//  Created by belal medhat on 24/05/2026.
//

import SwiftUI

struct HorizontalGrid<Item: Hashable, Cell: View>: View {
    let items: [Item]
    let spacing: CGFloat
    let cell: (Item) -> Cell

    init(items: [Item],
         spacing: CGFloat,
         @ViewBuilder cell: @escaping (Item) -> Cell) {
        self.items = items
        self.spacing = spacing
        self.cell = cell
    }
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: spacing) {
                ForEach(items, id: \.self) { item in
                    cell(item)
                }
            }
            .padding(.horizontal, Tokens.Layout.padding(.sixteen))
        }.fixedSize(horizontal: false, vertical: true)

    }
}

#Preview {
    HorizontalGrid(items: Array(1...20),
                   spacing: 16) { item in
        FeaturedCard(.init(id: 1,
                           iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                           title: "Monstera Deliciosa"))
        .frame(width: 300, height: 500)
    }
}
