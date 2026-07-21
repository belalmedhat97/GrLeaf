//
//  TaxonomyChain.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/07/2026.
//

import SwiftUI

struct TaxonomyChain: View {
    private let model: [TaxonomyNodeModel]
    init(_ model: [TaxonomyNodeModel]) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: 0) {
            ForEach(model) { model in
                TaxonomyNode(.init(rank: model.rank, name: model.name, isActive: model.isActive))
                model.isActive == false ? Connector() : nil
            }
        }
    }
    
    private struct Connector: View {
        var body: some View {
            HStack {
                Rectangle()
                    .fill(Tokens.Colors.Backgrounds.darkGray)
                    .frame(width: 2, height: 16)
                    .padding(.leading, 20)
                Spacer()
            }
        }
    }
}

#Preview {
    TaxonomyChain([.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae",isActive: true)])
}
