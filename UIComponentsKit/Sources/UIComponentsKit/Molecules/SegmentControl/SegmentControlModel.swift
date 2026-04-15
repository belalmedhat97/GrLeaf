//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 13/01/2026.
//

import SwiftUI

public protocol SegmentItemProtocol: Identifiable, Equatable, Hashable where ID == Self {
    var title: String { get }
}

@Observable
public final class SegmentControlModel<SegmentType: SegmentItemProtocol & CaseIterable> {

    public let items: [SegmentType]
    public var selected: SegmentType

    public init(
        items: [SegmentType] = Array(SegmentType.allCases),
        selected: SegmentType
    ) {
        self.items = items
        self.selected = selected
    }

    public func select(_ segment: SegmentType) {
        selected = segment
    }
}

