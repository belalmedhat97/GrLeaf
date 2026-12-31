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
            if model.showsSearch && model.showsFilters {
                SearchBar(model.searchField)
            } else if model.showsSearch {
                SearchField(model.searchField)
            } else if model.showsFilters {
                HStack {
                    Spacer()
                    FilterButton(action: model.searchField.onFilterTap, isActiveFilter: model.searchField.isActiveFilter)
                }
            }
            CollectionListContent(model: model, cell: cell)
        }
        .padding(.horizontal, 16)
        .toolbar {
            if let plantsCounter = model.header.plantsCounter {
                ToolbarItem(placement: .topBarTrailing) {
                    PlantsCounter(plantsCounter)
                }
            }
        }
    }
}

public struct ClassifiedPlantsPage<Cell: View>: View {
    private let title: String
    private let subtitle: String
    private let taxonomyHeader: FamilyHeaderModel?
    private let model: SeeAllPageModel<PlantCardModel>
    private let cell: (PlantCardModel) -> Cell

    public init(title: String, subtitle: String, taxonomyHeader: FamilyHeaderModel? = nil,
                model: SeeAllPageModel<PlantCardModel>,
                @ViewBuilder cell: @escaping (PlantCardModel) -> Cell) {
        self.title = title
        self.subtitle = subtitle
        self.taxonomyHeader = taxonomyHeader
        self.model = model
        self.cell = cell
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let taxonomyHeader {
                FamilyHeader(taxonomyHeader)
                    .padding(.horizontal, -16)
            } else {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(Tokens.Colors.Texts.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            HStack {
                Text("Plants").font(.headline)
                Spacer()
                FilterButton(action: model.searchField.onFilterTap, isActiveFilter: model.searchField.isActiveFilter)
                    .accessibilityLabel("Filter plants")
            }
            CollectionListContent(model: model, cell: cell)
        }
        .padding(.horizontal, 16)
        .toolbar {
            if let plantsCounter = model.header.plantsCounter {
                ToolbarItem(placement: .topBarTrailing) {
                    PlantsCounter(plantsCounter)
                }
            }
        }
    }
}

private struct CollectionListContent<Item: Hashable, Cell: View>: View {
    let model: SeeAllPageModel<Item>
    let cell: (Item) -> Cell

    var body: some View {
        Group {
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
                case .failed(let model):
                    ViewStateCard(model)
                }
                Spacer()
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
