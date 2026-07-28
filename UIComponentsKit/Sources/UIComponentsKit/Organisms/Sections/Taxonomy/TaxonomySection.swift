//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import SwiftUI

struct TaxonomySection: View {
    private let model: TaxonomySectionModel
    init(_ model: TaxonomySectionModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: 14) {
            SectionTitle(model.header)
            TaxonomyChain(model.taxonomies)
        }
    }
}

#Preview {
    let taxonomies: [TaxonomyNodeModel] = [.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae",isActive: true)]
    
    TaxonomySection(.init(header: .init(title: "Classification", systemIcon: "arrow.triangle.merge"), taxonomies: taxonomies))
}
