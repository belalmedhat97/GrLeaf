//
//  FamilySectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/06/2026.
//

import Foundation
import SwiftUI
public struct GenericHorizontalSectionModel<Item: Hashable> {
    public let header: SectionHeaderModel
    public var items: [Item]
    let spacing: CGFloat
    public init(header: SectionHeaderModel,
                items: [Item],
                spacing: CGFloat = Tokens.Layout.size(.thirtyTwo)) {
        self.header = header
        self.items = items
        self.spacing = spacing
    }
}

public struct GenericVerticalSectionModel<Item: Hashable> {
    public let header: SectionHeaderModel
    public var items: [Item]
    let columns: [GridItem]
    let spacing: CGFloat

    public init(
        header: SectionHeaderModel,
        items: [Item],
        columns: [GridItem],
        spacing: CGFloat = Tokens.Layout.size(.thirtyTwo)
    ) {
        self.header = header
        self.items = items
        self.columns = columns
        self.spacing = spacing
    }
}
