//
//  HorizontalGrid.swift
//  UIComponentsKit
//
//  Created by belal medhat on 24/05/2026.
//

import SwiftUI

struct HorizontalGrid<Item: Hashable, Content: View>: View {
    private let model: HorizontalGridModel<Item, Content>
    init(_ model: HorizontalGridModel<Item, Content>) {
        self.model = model
    }

    var body: some View {
        ScrollView(.horizontal) {
            LazyHGrid(rows: model.rows, spacing: model.spacing) {
                ForEach(model.items, id: \.self) { item in
                    model.cell(item)
                }
            }
        }
    }
}

#Preview {
    HorizontalGrid(
            HorizontalGridModel(
                items: Array(1...20),
                rows: [GridItem(.fixed(150))],
                spacing: 16,
                cell: { item in
                        FeaturedCard(.init(iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                                           title: "Monstera Deliciosa")).frame(width: 200, height: 300)
                    
                }
            )
        )
}
