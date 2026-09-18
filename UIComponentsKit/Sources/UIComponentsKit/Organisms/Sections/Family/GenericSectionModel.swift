//
//  FamilySectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/06/2026.
//

import Foundation
import SwiftUI
public struct GenericHorizontalSectionModel<Item: Hashable> {
    let header: SectionHeaderModel
    public var items: [Item]
    let spacing: CGFloat
    public init(header: SectionHeaderModel,
                items: [Item],
                spacing: CGFloat) {
        self.header = header
        self.items = items
        self.spacing = spacing
    }
}
