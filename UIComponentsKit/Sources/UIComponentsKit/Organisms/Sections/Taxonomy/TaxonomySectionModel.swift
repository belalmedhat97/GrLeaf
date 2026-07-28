//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import Foundation
public struct TaxonomySectionModel {
    let header: SectionTitleModel
    let taxonomies: [TaxonomyNodeModel]
    public init(header: SectionTitleModel, taxonomies: [TaxonomyNodeModel]) {
        self.header = header
        self.taxonomies = taxonomies
    }
}
