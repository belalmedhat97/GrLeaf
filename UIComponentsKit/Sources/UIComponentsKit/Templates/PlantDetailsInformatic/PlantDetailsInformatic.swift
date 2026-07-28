//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import SwiftUI
import MapKit
struct PlantDetailsInformaticTemplate: View {
    private let model: PlantDetailsInformaticModel
    init(_ model: PlantDetailsInformaticModel) {
        self.model = model
    }
    var body: some View {
        // Main Contents Sheet
        VStack(alignment: .center, spacing: 28) {
            DragPill()
                .padding(.top, 4)
                .frame(maxWidth: .infinity, alignment: .center)
            QuickInfoSection(model.quickInfoSection)
            
            // About Segment
            AboutPlantSection(model.aboutInfoSection)
            

            DistributionsSection(model.distributionsSection)
            
            TaxonomySection(model.taxonomySection)
            
//                        // Flower Segment
//                        VStack(spacing: 14) {
//                            Molecules.Titles.section(.init(title: "Flower", systemIcon: "leaf"))
//                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
//                                InfoCell(label: "Flower Color", value: "White / Cream", systemIcon: "paintpalette")
//                                InfoCell(label: "Conspicuous", value: "Yes", systemIcon: "eye")
//                            }
//                        }
//
//                        // Foliage Segment
//                        VStack(spacing: 14) {
//                            Molecules.Titles.section(.init(title: "Foliage", systemIcon: "leaf"))
//                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
//                                InfoCell(label: "Leaf Color", value: "Green", systemIcon: "paintpalette")
//                                InfoCell(label: "Texture", value: "Glossy, Waxy", systemIcon: "hand.raised")
//                                InfoCell(label: "Leaf Retention", value: "Evergreen — keeps leaves year round", systemIcon: "repeat")
//                                    .gridCellColumns(2)
//                            }
//                        }
            
            // Bottom buffer padding to guarantee content is readable behind floating sticky buttons
            Color.clear.frame(height: 160)
        }
        .padding(.horizontal, 20)
        .background(.white)
        .cornerRadius(28)
        .offset(y: -28)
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
    PlantDetailsInformaticTemplate(.init(quickInfoSection: quickSection,
                                         aboutInfoSection: aboutSection,
                                         distributionsSection: distributions,
                                         taxonomySection: taxonomy))
}
