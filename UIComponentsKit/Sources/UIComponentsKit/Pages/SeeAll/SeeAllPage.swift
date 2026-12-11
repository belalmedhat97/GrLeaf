//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/08/2026.
//

import SwiftUI

struct SeeAllPage<Item: Hashable, Content: View>: View {
    private let model: SeeAllPageModel<Item>
    private let cell: (Item) -> Content
    
    init(_ model: SeeAllPageModel<Item>,
         @ViewBuilder cell: @escaping (Item) -> Content) {
        self.model = model
        self.cell = cell
    }
    var body: some View {
        VStack(spacing: 16) {
            Molecules.Headers.seeAll(model.header)
            SearchBar(model.searchField)
            Divider().padding(.horizontal, -16)
            Group {
                switch model.listState {
                case .idle:
                    EmptyView()
                case .loading:
                    LoaderProgress()
                case .loaded(let item):
                    VerticalGrid(
                        items: item.items,
                        columns: item.rows,
                        spacing: item.spacing,
                        cell: cell
                    )
                case .empty(let model):
                    ViewStateCard(model)
                case .failed:
                    EmptyView()
                }
                Spacer()
            }
        }.padding(.horizontal, 16)
        .toolbar {
            if let plantsCounter = model.header.plantsCounter {
                ToolbarItem(placement: .topBarTrailing) {
                    PlantsCounter(plantsCounter)
                }
            }
        }
    }
}

#Preview {
    let title: BasicLabelModel = .init(text: "Plants",
                                       style: .headline2,
                                       isMultiline: true,
                                       multilineTextAlignment: .leading)
    
    let searchField: SearchInputFieldModel = .init(placeholder: "Search plants", text: "", style: .primary, onFilterTap: {})
    
    let list: SeeAllListModel = .init(items: Array(1...20),
                                      rows: [GridItem(.flexible())],
                                      spacing: Tokens.Layout.size(.sixteen))
    SeeAllPage(.init(header: .init(
        title: title,
        plantsCounter: .init(
            count: 123_234,
            isLoading: false,
            accessibilityLabel: "123234 plants"
        )
    ), searchField: searchField,
                     listState: .loaded(list)),
               cell: { item in
        
        FamilyCard(.init(id: 1,
                         name: "belal",
                         commonName: nil,
                         slug: "medhat",
                         division: nil))
        .frame(minWidth: 150, maxWidth: .infinity, minHeight: 100, maxHeight: .infinity)
    })
}
