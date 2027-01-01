//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import SwiftUI
import MapKit
struct PlantDetailsPage: View {
    let state: ViewState<PlantDetailsPageModel>
    let onAskAI: (() -> Void)?

    init(_ model: PlantDetailsPageModel) {
        state = .loaded(model)
        onAskAI = nil
    }

    init(state: ViewState<PlantDetailsPageModel>, onAskAI: (() -> Void)?) {
        self.state = state
        self.onAskAI = onAskAI
    }

    var body: some View {
        ZStack {
            switch state {
            case .idle:
                EmptyView()
            case .loading:
                Atoms.Views.loader()
            case .loaded(let model):
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 0) {
                        Molecules.Headers.hero(model.header)
                            .padding(.bottom, -28)
                        PlantDetailsInformaticTemplate(model.details)
                            .padding(.bottom, onAskAI == nil ? 0 : 72)
                    }
                }
                .edgesIgnoringSafeArea(.top)
                .overlay(alignment: .bottomTrailing) {
                    if let onAskAI {
                        AskAIButton(action: onAskAI)
                            .padding(.trailing, 20)
                            .padding(.bottom, 16)
                    }
                }
            case .empty(let message), .failed(let message):
                ViewStateCard(message)
            }
        }
    }
}

private struct AskAIButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: "bubble.left")
                    .overlay {
                        Image(systemName: "sparkle")
                            .font(.caption2)
                    }
                    .font(.title3)
                    .foregroundStyle(Tokens.Colors.Backgrounds.lightGreen)
                    .accessibilityHidden(true)
                Text("Ask AI")
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 18)
            .frame(minHeight: 48)
            .background(
                LinearGradient(colors: [Color(red: 0.13, green: 0.22, blue: 0.26),
                                        Color(red: 0.02, green: 0.40, blue: 0.37)],
                               startPoint: .leading, endPoint: .trailing),
                in: Capsule()
            )
            .contentShape(Capsule())
            .shadow(color: .black.opacity(0.22), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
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
    let plant = PlantDetailsPageModel(header: HeroHeaderModel(
        imageURL: URL(string: "https://storage.googleapis.com/banani-generated-images/generated-images/2df8a47b-8684-4f45-86e3-60f7980e4c2f.jpg"),
        placeholder: .init(.leafWhite),
        title: "Monstera Deliciosa",
        scientificName: "Monstera deliciosa Liebm.",
        description: "Described by F.M. Liebmann, 1849"
    ), details: detailsOfPlant)
    NavigationStack {
        PlantDetailsPage(state: .loaded(plant), onAskAI: {})
    }
}
