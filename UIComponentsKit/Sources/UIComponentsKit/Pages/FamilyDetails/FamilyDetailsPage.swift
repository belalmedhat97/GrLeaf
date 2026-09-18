//
//  FamilyDetailsView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 19/08/2026.
//


import SwiftUI
struct FamilyDetailsPage: View {
    private let model: FamilyDetailsPageModel
    init(_ model: FamilyDetailsPageModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: 32) {
            FamilyHeader(model.header)
            Divider().padding(0)
            Group {
                switch model.state {
                case .idle:
                    Spacer()
                case .loading:
                    LoaderProgress()
                case .loaded(let plants):
                    FamilyDetailsSection(plants) { plant in
                        Molecules.Cards.featured(plant)
                            .frame(maxWidth: .infinity, minHeight: 450)
                            .padding(.horizontal, Tokens.Layout.size(.sixteen))
                    } onHeaderTap: {
                        print("")
                    }
                case .empty(let model):
                    ViewStateCard(model)
                case .failed:
                    EmptyView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
        }
        
    }
}

#Preview {
    let headerModel = FamilyHeaderModel(
        name: "family.name",
        subtitle:  "Plant family",
        division: "family.division"
    )
    let featuredCard = FeaturedCardModel(id: 1,
                                         iconUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                                         title: "Monstera Deliciosa")
    var sectionModel = FamilyDetailsSectionModel<FeaturedCardModel>(sectionTitle: "Plants in family",
                                                                    buttonTitle: "See All",
                                                                    items: [featuredCard],
                                                                    columns: [GridItem(.adaptive(minimum: 250))],
                                                                    spacing: Tokens.Layout.size(.thirtyTwo))
    FamilyDetailsPage(.init(header: headerModel))
}

