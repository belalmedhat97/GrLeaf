//
//  GenusSection.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/05/2026.
//

import SwiftUI

struct FamilySection<Item: Hashable, Content: View>: View {
    private let model: FamilySectionModel<Item>
    private let cell: (Item) -> Content
    var onHeaderTap: ()->() = {}
    
    init(_ model: FamilySectionModel<Item>,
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
        }
        
    }
}

#Preview {
    FamilySection(.init(sectionTitle: "Families",
                       buttonTitle: "See All",
                       items: Array(1...20),
                       rows: [GridItem(.fixed(150))],
                       spacing: Tokens.Layout.size(.sixteen)),
                 cell: { item in
        
        FamilyCard(.init(id: 1,
                                name: "belal",
                                commonName: nil,
                                slug: "medhat",
                                division: "animals"))
     .frame(width: 200, height: 100)
 })
}
