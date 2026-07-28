//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import SwiftUI

struct AboutPlantSection: View {
    private let model: AboutPlantSectionModel
    init(_ model: AboutPlantSectionModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: 14) {
            SectionTitle(model.header)
            AboutCard(model.about)
        }
    }
}

#Preview {
    let aboutInfo: AboutCardModel = .init(description: "Monstera deliciosa, commonly known as the Swiss cheese plant, is a species of flowering plant native to tropical forests of southern Mexico and Central America. It is widely cultivated as a houseplant for its striking, large-lobed leaves.",
                                          observationsTitle: "Observations",
                                          observations: "8,241 recorded worldwide",
                                          authorTitle: "Author",
                                          author: "F.M. Liebmann",
                                          BibliographyTitle: "Bibliography",
                                          Bibliography: "Vidensk. Meddel. Naturhist. Foren. Kjøbenhavn (1849)")
    AboutPlantSection(.init(header: .init(title: "About this Plant", systemIcon: "book.pages"),
                            about: aboutInfo))
}
