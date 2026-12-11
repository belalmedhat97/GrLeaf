//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import Foundation
public struct TaxonomyNodeModel: Identifiable {
    public let id = UUID()
    let rank: String
    let name: String
    var isActive: Bool = false
    public init(rank: String, name: String, isActive: Bool = false) {
        self.rank = rank
        self.name = name
        self.isActive = isActive
    }
}
