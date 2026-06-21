//
//  PerDaySectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 18/06/2026.
//

import SwiftUI

struct PerDaySection: View {
    private let model: PerDaySectionModel
    init(_ model: PerDaySectionModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: .zero) {
            HStack() {
                BasicLabel(.init(text: model.sectionTitle,
                                 style: .primary))
                Spacer()
            }.padding(.horizontal, Tokens.Layout.padding(.sixteen))
            PlantInfoCard(model.cardItem)
        }
    }
}

#Preview {
    PerDaySection(.init(sectionTitle: "✨ Plant of the day", cardItem: (.init(id: 100,
                                                                             imageUrl: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                                                                             commonName: "Monstera Deliciosa",
                                                                             scientificName: "Monstera deliciosa", informaticList: [
                                                                                 InformaticHeaderModel(label: "Family", value: "Araceae"),
                                                                                                     InformaticHeaderModel(label: "Genus", value: "Monstera"),
                                                                                                     InformaticHeaderModel(label: "Division", value: "Magnoliophyta"),
                                                                                                     InformaticHeaderModel(label: "Origin", value: "Central America")
                                                                             ],
                                                                             addToFavAction: {})
                                                             )))
}
