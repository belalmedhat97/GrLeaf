//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 02/08/2026.
//

import Foundation
import SwiftUI
enum SeeAllCellType {
    case plant
    case family
}
@Observable
public class SeeAllPageModel<Item: Hashable> {
    public var header: SeeAllHeaderModel
    let searchField: SearchInputFieldModel
    public var listState: ViewState<SeeAllListModel<Item>, ViewStateModel> = .idle

    public init(header: SeeAllHeaderModel,
                searchField: SearchInputFieldModel,
                listState: ViewState<SeeAllListModel<Item>, ViewStateModel>) {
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
