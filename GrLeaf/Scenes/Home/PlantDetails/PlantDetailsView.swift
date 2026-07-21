//
//  PlantDetails.swift
//  GrLeaf
//
//  Created by belal medhat on 14/07/2026.
//

import SwiftUI
import UIComponentsKit
import MapKit


// MARK: - 6. FULL PAGE LAYOUT
struct PlantDetailsView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    
                    // Hero Header
                    Molecules.Headers.hero(HeroHeaderModel(
                        imageURL: URL(string: "https://storage.googleapis.com/banani-generated-images/generated-images/2df8a47b-8684-4f45-86e3-60f7980e4c2f.jpg"),
                        placeholder: .init(.leafWhite),
                        title: "Monstera Deliciosa",
                        scientificName: "Monstera deliciosa Liebm.",
                        description: "Described by F.M. Liebmann, 1849"
                    ))
                    
                    // Main Contents Sheet
                    VStack(alignment: .center, spacing: 28) {
                        Atoms.Shapes.dragPill()
                            .padding(.top, 4)
                            .frame(maxWidth: .infinity, alignment: .center)
                        
                        // Quick Info Segment
                        VStack(alignment: .leading, spacing: 14) {
                            Molecules.Titles.section(.init(title: "Quick Info", systemIcon: "square.grid.2x2"))
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    Molecules.Cards.quick(.init(title: "Family",
                                                                value: "Araceae", systemIcon: "arrow.triangle.branch"))
                                    Molecules.Cards.quick(.init(title: "Genus", value: "Monstera", systemIcon: "leaf"))
                                    Molecules.Cards.quick(.init(title: "Rank", value: "Species", systemIcon: "tag"))
                                    Molecules.Cards.quick(.init(title: "Status", value: "Accepted", systemIcon: "checkmark.circle"))
                                    Molecules.Cards.quick(.init(title: "Type", value: "Wild", systemIcon: "leaf.arrow.triangle.circlepath"))
                                    Molecules.Cards.quick(.init(title: "Year", value: "1849", systemIcon: "calendar"))
                                }
                                .padding(.horizontal, 20)
                            }
                            .padding(.horizontal, -20)
                        }
                        
                        // About Segment
                        VStack(spacing: 14) {
                            Molecules.Titles.section(.init(title: "About this Plant", systemIcon: "book.pages"))
                            Molecules.Cards.about(.init(description: "Monstera deliciosa, commonly known as the Swiss cheese plant, is a species of flowering plant native to tropical forests of southern Mexico and Central America. It is widely cultivated as a houseplant for its striking, large-lobed leaves.",
                                                        observationsTitle: "Observations",
                                                        observations: "8,241 recorded worldwide",
                                                        authorTitle: "Author",
                                                        author: "F.M. Liebmann",
                                                        BibliographyTitle: "Bibliography",
                                                        Bibliography: "Vidensk. Meddel. Naturhist. Foren. Kjøbenhavn (1849)"))
                        }
                        

                        VStack(alignment: .leading, spacing: 14) {
                            Molecules.Titles.section(.init(title: "Distribution", systemIcon: "mappin.and.ellipse"))
                            Molecules.item.map(.init([.init(country: "Egypt", coordinates: CLLocationCoordinate2D(latitude: 30.033333,
                                                                                                                   longitude: 31.233334)),
                                                             .init(country: "Jordon", coordinates: CLLocationCoordinate2D(latitude: 30.033333,
                                                                                                                          longitude: 35.233334))
                                             ]))
                            .frame(height: 160)
                            .cornerRadius(Tokens.Layout.radius(.twelve))
                            .clipped()
                            Molecules.Lists.chips(["Mexico", "Guatemala", "Honduras", "Costa Rica", "Panama", "Colombia", "Central America"])
                        }
                        
                        // Taxonomy Chain Segment
                        VStack(spacing: 14) {
                            Molecules.Titles.section(.init(title: "Classification", systemIcon: "arrow.triangle.merge"))
                            Molecules.Lists.taxonomy([.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"),.init(rank: "Kingdom", name: "Plantae"), .init(rank: "Kingdom", name: "Plantae",isActive: true)])
                        }
                        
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
            .edgesIgnoringSafeArea(.top)
            
//            // Bottom Sticky Actions
//            VStack(spacing: 10) {
//                Spacer()
//                Button(action: {}) {
//                    HStack(spacing: 10) {
//                        Image(systemName: "cart.fill")
//                        Text("Add to My Garden")
//                    }
//                    .font(.system(size: 16, weight: .bold))
//                    .foregroundColor(PlantAppTheme.primaryForeground)
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 52)
//                    .background(PlantAppTheme.primary)
//                    .cornerRadius(PlantAppTheme.radiusXl)
//                }
//                
//                Button(action: {}) {
//                    Text("Identify Similar Plant")
//                        .font(.system(size: 15, weight: .semibold))
//                        .foregroundColor(PlantAppTheme.primary)
//                        .frame(maxWidth: .infinity)
//                        .frame(height: 48)
//                        .background(PlantAppTheme.secondary)
//                        .cornerRadius(PlantAppTheme.radiusXl)
//                }
//            }
//            .padding(.horizontal, 20)
//            .padding(.bottom, 24)
        }
        .background(.white)
    }
}

// MARK: - PREVIEW PROVIDER
struct PlantDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        PlantDetailsView()
    }
}
