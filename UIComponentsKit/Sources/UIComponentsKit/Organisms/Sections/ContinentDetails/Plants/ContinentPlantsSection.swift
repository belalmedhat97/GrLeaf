//
//  ContinentPlantsSection.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI



struct ContinentPlantsSection: View {
    private let model: ContinentPlantsSectionModel
    
    init(_ model: ContinentPlantsSectionModel) {
        self.model = model
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: Tokens.Layout.size(.sixteen)) {
            switch model.state {
            case .idle:
                EmptyView()
            case .loading:
                Skeleton(.horizontalSection(.plants))
            case .loaded(let plants):
                GenericHorizontalSection(
                    .init(
                        header: .init(
                            title: model.title,
                            buttonTitle: model.seeAllTitle
                        ),
                        items: plants,
                        spacing: Tokens.Layout.size(.sixteen)
                    )
                ) { plant in
                    PlantCard(plant)
                        .onTapGesture {
                            model.onSelectPlant(plant)
                        }
                } onHeaderTap: {
                    model.onSeeAll()
                }
            case .failed(let error), .empty(let error):
                ViewStateCard(error)
            }
        }
    }
}
    
#Preview {
    ContinentPlantsSection(.init(title: "Plants from",
                                 state: .loading,
                                 onSelectPlant: { _ in }))
}
