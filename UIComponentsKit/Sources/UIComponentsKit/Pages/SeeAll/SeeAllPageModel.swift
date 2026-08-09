//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 02/08/2026.
//

import Foundation
import SwiftUI
public enum ViewState<T> {
    case idle
    case loading
    case loaded(T)
    case failed(Error)
}
enum SeeAllCellType {
    case plant
    case family
}
public struct SeeAllPageModel<Item: Hashable> {
    let header: SeeAllHeaderModel
    let searchField: SearchInputFieldModel
    public var listState: ViewState<SeeAllListModel<Item>> = .idle

    public init(header: SeeAllHeaderModel,
                searchField: SearchInputFieldModel,
                listState: ViewState<SeeAllListModel<Item>>) {
        self.header = header
        self.searchField = searchField
        self.listState = listState
    }
}

public struct SeeAllListModel<Item: Hashable> {
    public var items: [Item]
    let rows: [GridItem]
    let spacing: CGFloat
    public init(items: [Item],
         rows: [GridItem],
         spacing: CGFloat) {
        self.items = items
        self.rows = rows
        self.spacing = spacing
    }
}
