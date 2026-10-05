//
//  ContinentSelector.swift
//  UIComponentsKit
//
//  Created by belal medhat on 05/10/2026.
//

import SwiftUI
struct ContinentSelector: View {

    let continents: [Continent]
    let onSelect: (String) -> Void

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 16) {
                ForEach(continents) { continent in
                    ContinentChip(
                        continent: continent,
                        action: {
                            onSelect(continent.title)
                        }
                    )
                }
            }
        }
        .scrollIndicators(.hidden)
        .contentMargins(.horizontal, 16)
    }
}
#Preview {
    ContinentSelector(
        continents: Continent.allCases,
        onSelect: { continentName in
            print(continentName)
        }
    )
}
