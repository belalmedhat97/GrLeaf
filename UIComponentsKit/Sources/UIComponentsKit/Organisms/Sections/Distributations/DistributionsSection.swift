//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import SwiftUI
import MapKit
struct DistributionsSection: View {
    private let model: DistributionsSectionModel
    init(_ model: DistributionsSectionModel) {
        self.model = model
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitle(model.header)
            DistributionsMap(model.locations)
            .frame(height: 160)
            .cornerRadius(Tokens.Layout.radius(.twelve))
            .clipped()
            CustomChipFlow(chips: model.locationsTitles)
        }
    }
}

#Preview {
    let locations: [PlantMapModel] = [.init(country: "Egypt", coordinates: CLLocationCoordinate2D(latitude: 30.033333,
                                                                                                        longitude: 31.233334)),
                                                  .init(country: "Jordon", coordinates: CLLocationCoordinate2D(latitude: 30.033333,
                                                                                                               longitude: 35.233334))]
    let locationsTitle: [chipModel] = [.init(icon: "🇪🇬", text: "egypt"),
                                       .init(icon: "🇲🇽", text: "Mexico"),
                                       .init(icon: "🇲🇽", text: "Guatemala"),
                                       .init(icon: "🇲🇽", text: "Honduras"),
                                       .init(icon: "🇲🇽", text: "Costa Rica"),
                                       .init(icon: "🇲🇽", text: "Panama"),
                                       .init(icon: "🇲🇽", text: "Colombia"),
                                       .init(icon: "🇲🇽", text: "Central America")]
    DistributionsSection(.init(header: .init(title: "Distribution", systemIcon: "mappin.and.ellipse"),
                                 locations: locations,
                               locationsTitle: locationsTitle))
}
