//
//  FamilyDetailsView.swift
//  GrLeaf
//
//  Created by belal medhat on 28/06/2026.
//

import SwiftUI
import UIComponentsKit
struct FamilyDetailsView: View {
    @Bindable private var viewModel: FamilyDetailsViewModel
    init(_ viewModel: FamilyDetailsViewModel) {
        self.viewModel = viewModel
    }
    var body: some View {
        VStack(spacing: 32) {
            Molecules.Headers.basic(viewModel.header)
                .padding(.horizontal, Tokens.Layout.padding(.thirtyTwo))
            if let family = viewModel.familyDetails {
                Organisms.Sections.familyDetails(family) { item in
                    Molecules.Cards.family(item)
                        .frame(maxWidth: .infinity, minHeight: 200)
                }
            }
            
        }
        
    }
}

#Preview {
    FamilyDetailsView(.init(id: 0,
                            header: .init(primarylabelModel: .init(text: "family name",
                                                                   style: .primary,
                                                                   isMultiline: true, multilineTextAlignment: .leading), primaryLabelAlignment: .leading, secondarylabelModel: .init(text: "slug name",
                                                                                                                                                                                     style: .secondary,
                                                                                                                                                                                     isMultiline: true, multilineTextAlignment: .leading), secondaryLabelAlignment: .leading)))
}
