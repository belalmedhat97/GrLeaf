//
//  ContinentIcon.swift
//  UIComponentsKit
//
//  Created by belal medhat on 05/10/2026.
//


import SwiftUI

struct ContinentIcon: View {

    let continent: Continent
    let size: CGFloat

    init(
        _ continent: Continent,
        size: CGFloat = 50
    ) {
        self.continent = continent
        self.size = size
    }

    var body: some View {
        Image(continent.imageName)
            .resizable()
            .renderingMode(.template)
            .scaledToFit()
            .frame(
                width: size,
                height: size
            )
    }
}

#Preview {
    ContinentIcon(.europe)
        .foregroundStyle(.black)
        .padding()
}
