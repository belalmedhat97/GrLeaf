//
//  FamilyDetailsSection.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/05/2026.
//

import SwiftUI

struct FamilyDetailsSection<Item: Hashable, Content: View>: View {
    private let model: FamilyDetailsSectionModel<Item>
    private let cell: (Item) -> Content
    let onHeaderTap: ()->() = {}
    
    init(_ model: FamilyDetailsSectionModel<Item>,
         @ViewBuilder cell: @escaping (Item) -> Content,
         onHeaderTap: ()->() = {}) {
        self.model = model
        self.cell = cell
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
            VerticalGrid(
                items: model.items,
                columns: model.columns,
                spacing: model.spacing,
                cell: cell
            )
        }
        
    }
}

#Preview {
    FamilyDetailsSection(.init(sectionTitle: "Plants in family",
                       buttonTitle: "See All",
                       items: Array(1...20),
                       columns: [GridItem(.adaptive(minimum: 250))],
                       spacing: Tokens.Layout.size(.thirtyTwo)),
                 cell: { item in
        
        FeaturedCard(.init(id: 1,
                           iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                           title: "Monstera Deliciosa"))
     .frame(height: 450)
 })
}
