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
    public let list: SeeAllListModel<Item>
    public init(header: SeeAllHeaderModel,
                list: SeeAllListModel<Item>) {
        self.header = header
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
