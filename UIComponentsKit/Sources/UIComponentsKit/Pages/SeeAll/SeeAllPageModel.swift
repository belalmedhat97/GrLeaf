//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 02/08/2026.
//

import Foundation
import SwiftUI
public struct SeeAllPageModel<Item: Hashable> {
    let header: SeeAllHeaderModel
    let searchField: SearchInputFieldModel
    public let list: SeeAllListModel<Item>
    public init(header: SeeAllHeaderModel,
                searchField: SearchInputFieldModel,
                list: SeeAllListModel<Item>) {
        self.header = header
        self.searchField = searchField
        self.list = list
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
