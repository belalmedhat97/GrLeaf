//
//  FamilyDetailsSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 12/06/2026.
//

import Foundation
import SwiftUI
public struct FamilyDetailsSectionModel<Item: Hashable> {
    let sectionTitle: String
    let buttonTitle: String?
    public var items: [Item]
    let columns: [GridItem]
    let spacing: CGFloat
    public init(sectionTitle: String,
                buttonTitle: String? = nil,
                items: [Item],
                columns: [GridItem],
                spacing: CGFloat) {
        self.sectionTitle = sectionTitle
        self.buttonTitle = buttonTitle
        self.items = items
        self.columns = columns
        self.spacing = spacing
    }
}
