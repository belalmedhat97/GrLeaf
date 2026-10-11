//
//  FamilyDetailsView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 19/08/2026.
//


import SwiftUI
struct FamilyDetailsPage: View {
    private let model: FamilyDetailsPageModel
    private let onSelectPlant: (FeaturedCardModel) -> Void

    init(
        _ model: FamilyDetailsPageModel,
        onSelectPlant: @escaping (FeaturedCardModel) -> Void
    ) {
        self.model = model
        self.onSelectPlant = onSelectPlant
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
                            .contentShape(Rectangle())
                            .onTapGesture {
                                onSelectPlant(plant)
                            }
                            .padding(.horizontal, Tokens.Layout.size(.sixteen))
                    }
                case .empty(let model):
                    ViewStateCard(model)
                case .failed:
                    EmptyView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                PlantsCounterTemplate(model.plantsCounterState)
            }
        }
    }
}

#Preview {
    let headerModel = FamilyHeaderModel(
        name: "family.name",
        subtitle:  "Plant family",
        division: "family.division"
    )
    FamilyDetailsPage(.init(header: headerModel), onSelectPlant: { _ in })
}

