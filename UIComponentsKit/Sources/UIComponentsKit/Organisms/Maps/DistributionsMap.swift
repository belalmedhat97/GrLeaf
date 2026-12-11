//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/07/2026.
//

import SwiftUI
import MapKit

// A complete interactive map experience.
struct DistributionsMap: View {
    private let model: [PlantMapModel]
    init(_ model: [PlantMapModel]) {
        self.model = model
    }
    var body: some View {
            Map {
                
                ForEach(model, id: \.country) { location in
                    Annotation(location.country,
                               coordinate: location.coordinates) {
                        Image(.leafWhite)
                            .resizable()
                            .background(Circle()
                                .frame(width: 32, height: 32, alignment: .center)
                                .foregroundStyle(Tokens.Colors.Backgrounds.darkGreen)
                                .padding(1)
                                .shadow(color: .black, radius: 3)
                               )
                            .frame(width: 20, height: 20, alignment: .center)
                            
                    }
                }
            }.mapControls {
                MapCompass()
                MapScaleView()
                MapPitchToggle()
                MapScaleView()
            }
        }
}

#Preview {
    DistributionsMap(.init([.init(country: "Egypt", coordinates: CLLocationCoordinate2D(latitude: 30.033333,
                                                                          longitude: 31.233334)),
                    .init(country: "Jordon", coordinates: CLLocationCoordinate2D(latitude: 30.033333,
                                                                                 longitude: 35.233334))
    ]))
}
