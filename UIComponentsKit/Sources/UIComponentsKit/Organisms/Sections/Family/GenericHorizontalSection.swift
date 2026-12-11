//
//  GenusSection.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/05/2026.
//

import SwiftUI

public struct GenericHorizontalSection<Item: Hashable, Content: View>: View {
    private let model: GenericHorizontalSectionModel<Item>
    private let cell: (Item) -> Content
    var onHeaderTap: ()->() = {}
    
    public init(
        _ model: GenericHorizontalSectionModel<Item>,
        @ViewBuilder cell: @escaping (Item) -> Content,
        onHeaderTap: @escaping () -> Void = {}
    ) {
        self.model = model
        self.cell = cell
        self.onHeaderTap = onHeaderTap
    }
    public var body: some View {
        VStack(spacing: Tokens.Layout.padding(.sixteen)) {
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
    VStack {
        GenericHorizontalSection(.init(header: .init(title: "Families",
                                                     buttonTitle: "See All"),
                                       items: Array(1...20),
                                       spacing: Tokens.Layout.size(.sixteen)),
                                 cell: { item in
            FamilyCard(.init(id: 1,
                             name: "belal",
                             commonName: nil,
                             slug: "medhat",
                             division: "animals"))
        })
        
        GenericHorizontalSection(.init(header: .init(title: "Genus",
                                         buttonTitle: "See All"),
                           items: Array(1...20),
                           spacing: Tokens.Layout.size(.sixteen)),
                     cell: { item in
            
            GenusCard(.init(genusName: "gunes", familyName: "family"))
        })
    }
    
}
