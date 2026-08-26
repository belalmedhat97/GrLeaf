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
            Pages.Screens.familyDetails(viewModel.familyInformation)
//            if let header = viewModel.header {
//                Molecules.Headers.basic(header)
//            }
//            Divider().padding(0)
//            if let family = viewModel.familyDetails {
//                Organisms.Sections.familyDetails(family) { item in
//                    Molecules.Cards.featured(item)
//                        .frame(maxWidth: .infinity, minHeight: 450)
//                        .padding(.horizontal, Tokens.Layout.size(.sixteen))
//                }
//            }
            
        }.padding(.horizontal, Tokens.Layout.padding(.sixteen))
            .task {
            await viewModel.getDetails()
        }
        
    }
}

#Preview {
    let screenInfo = FamilyInfoScreenModel(id: "1",
                                           name: "family name",
                                           slug: "family",
                                           division: "Divison")
    FamilyDetailsView(.init(FamilyDependenciesImpl(info: screenInfo,
                                                   appContainer: AppContainer())))
}
