//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 13/01/2026.
//

import Foundation
public struct SegmentItemModel: Identifiable, Equatable {
    public let id: UUID = .init()
    let title: String
    var isSelected: Bool
    public init(title: String,  isSelected: Bool) {
        self.title = title
        self.isSelected = isSelected
    }
}
