//
//  GenusSection.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/05/2026.
//

import SwiftUI

struct GenusSection<Item: Hashable, Content: View>: View {
    private let model: GenericHorizontalSectionModel<Item>
    private let cell: (Item) -> Content
    var onHeaderTap: ()->() = {}
    
    init(_ model: GenericHorizontalSectionModel<Item>,
         @ViewBuilder cell: @escaping (Item) -> Content,
         onHeaderTap: @escaping ()->() = {}) {
        self.model = model
        self.cell = cell
        self.onHeaderTap = onHeaderTap
    }
    public var body: some View {
        VStack(spacing: .zero) {
            SectionHeader(model.header,
                          onHeaderTap: onHeaderTap)
            .padding(.horizontal, Tokens.Layout.padding(.sixteen))
            HorizontalGrid(
                items: model.items,
                spacing: model.spacing,
                cell: cell
            )
        }
        
    }
}

#Preview {
    GenusSection(.init(header: .init(title: "Genus",
                                     buttonTitle: "See All"),
                       items: Array(1...20),
                       spacing: Tokens.Layout.size(.sixteen)),
                 cell: { item in
        
        GenusCard(.init(genusName: "gunes", familyName: "family"))
//     .frame(width: 200, height: 100)
 })
}

