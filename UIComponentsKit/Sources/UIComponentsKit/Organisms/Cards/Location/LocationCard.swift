//
//  PlantLocationCard.swift
//  UIComponentsKit
//
//  Created by belal medhat on 27/08/2026.
//

import SwiftUI

// Full feature card assembling Atoms and Molecules
struct LocationCard: View {
    private let model: LocationCardModel
    init(_ model: LocationCardModel) {
        self.model = model
    }
    var body: some View {
        ZStack(alignment: .leading) {
            Image(uiImage: model.background)
                .resizable()
                .scaledToFill()
                .overlay(
                    LinearGradient(
                        colors: [.black.opacity(0.4), .clear],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                ).cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 16) {
                DefaultChip(model.chip)
                BasicHeader(model.header)
                BasicButton(model.button, model.onButtonTap)
                    .frame(width: 150)
            }
            .padding(24)
        }
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(20)

       
    }
}
#Preview {
    let chip = DefaultChipModel(icon: "📍",
                                text: "Location based",
                                style: .secondary)
    let header = BasicHeaderModel( primarylabelModel: .init(text: "Find Plants Near You",
                                                            style: .headline3),
                                   primaryLabelAlignment: .leading,
                                   secondarylabelModel: .init(text: "Discover native species in your area",
                                                              style: .subtitle),
                                   secondaryLabelAlignment: .leading)
    let button = BasicButtonModel(title: "Enable Location",
                                  style: .option,
                                  height: 30,
                                  alignment: .center)
    LocationCard(.init(chip: chip,
                       header: header,
                       button: button,
                       background: UIImage(resource: .landscape),
                       onButtonTap: {
        
    }))
}
