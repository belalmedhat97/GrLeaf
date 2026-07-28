//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import SwiftUI
import MapKit
struct PlantDetailsPage: View {
    private let model: PlantDetailsPageModel
    init(_ model: PlantDetailsPageModel) {
        self.model = model
    }
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    Molecules.Headers.hero(model.header)
                    PlantDetailsInformaticTemplate(model.details)
                }
            }
            .edgesIgnoringSafeArea(.top)
        }
        .background(.white)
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
    
    let info: [QuickInfoModel] = [.init(title: "Family",
                      value: "Araceae", systemIcon: "arrow.triangle.branch"),
                .init(title: "Genus", value: "Monstera", systemIcon: "leaf"),
                .init(title: "Rank", value: "Species", systemIcon: "tag"),
                                  .init(title: "Status", value: "Accepted", systemIcon: "checkmark.circle"),
                                  .init(title: "Type", value: "Wild", systemIcon: "leaf.arrow.triangle.circlepath"),
                                  .init(title: "Year", value: "1849", systemIcon: "calendar")
    ]
    
    let taxonomies: [TaxonomyNodeModel] = [.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae",isActive: true)]
    let header: SectionTitleModel = .init(title: "Quick Info", systemIcon: "square.grid.2x2")
    
    let quickSection = QuickInfoSectionModel(header: header, info: info)
    let aboutSection = AboutPlantSectionModel(header: header, about: aboutInfo)
    let distributions = DistributionsSectionModel(header: header, locations: locations, locationsTitle: locationsTitle)
    let taxonomy = TaxonomySectionModel(header: header, taxonomies: taxonomies)
    let detailsOfPlant: PlantDetailsInformaticModel = .init(quickInfoSection: quickSection,
                                                                   aboutInfoSection: aboutSection,
                                                                   distributionsSection: distributions,
                                                                   taxonomySection: taxonomy)
    PlantDetailsPage(.init(header: HeroHeaderModel(
        imageURL: URL(string: "https://storage.googleapis.com/banani-generated-images/generated-images/2df8a47b-8684-4f45-86e3-60f7980e4c2f.jpg"),
        placeholder: .init(.leafWhite),
        title: "Monstera Deliciosa",
        scientificName: "Monstera deliciosa Liebm.",
        description: "Described by F.M. Liebmann, 1849"
    ), details: detailsOfPlant))
}
