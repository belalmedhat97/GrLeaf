//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/05/2026.
//

import SwiftUI

struct FeaturedSection<Item: Hashable, Content: View>: View {
    private let model: FeaturedSectionModel<Item>
    private let cell: (Item) -> Content
    var onHeaderTap: ()->() = {}
    
    init(_ model: FeaturedSectionModel<Item>,
         @ViewBuilder cell: @escaping (Item) -> Content,
         onHeaderTap: @escaping ()->() = {}) {
        self.model = model
        self.cell = cell
        self.onHeaderTap = onHeaderTap
    }
    public var body: some View {
        VStack(spacing: .zero) {
            HStack() {
                BasicLabel(.init(text: model.sectionTitle,
                                 style: .primary))
                Spacer()
                if let buttonTitle = model.buttonTitle {
                    BasicButton(.init(title: buttonTitle,
                                      style: .clear))
                    {
                        onHeaderTap()
                    }
                    .frame(width: Tokens.Layout.size(.sixtyFour))
                }
            }.padding(.horizontal, Tokens.Layout.padding(.sixteen))
            HorizontalGrid(
                items: model.items,
                rows: model.rows,
                spacing: model.spacing,
                cell: cell
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        
    }
}

#Preview {
    FeaturedSection(.init(sectionTitle: "Featured",
                          buttonTitle: "See All",
                          items: Array(1...20),
                          rows: [GridItem(.fixed(150))],
                          spacing: Tokens.Layout.size(.sixteen)),
                    cell: { item in
        FeaturedCard(.init(id: 1,
                           iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                           title: "Monstera Deliciosa"))
        .frame(minWidth: 350, minHeight: 400, maxHeight: .infinity)
    }
    )
}
