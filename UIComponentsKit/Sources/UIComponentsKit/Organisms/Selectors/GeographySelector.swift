//
//  GeographySelector.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

struct ContinentPillSelector: View {
    private let model: ContinentPillSelectorModel

    init(_ model: ContinentPillSelectorModel) {
        self.model = model
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: Tokens.Layout.size(.eight)) {
                ForEach(model.continents) { continent in
                    GeographySelectionChip(
                        .init(
                            title: continent.title,
                            isSelected: continent == model.selectedContinent,
                            action: { model.onSelect(continent) }
                        )
                    )
                }
            }
        }
    }
}

struct CountryPillSelector: View {
    private let model: CountryPillSelectorModel
    private let onSelect: (String?) -> Void

    init(_ model: CountryPillSelectorModel, onSelect: @escaping (String?) -> Void) {
        self.model = model
        self.onSelect = onSelect
    }

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: Tokens.Layout.size(.eight)) {
                GeographySelectionChip(
                    .init(
                        title: model.allCountriesTitle,
                        icon: "🌍",
                        isSelected: model.selectedCountryID == nil,
                        action: { onSelect(nil) }
                    )
                )

                ForEach(model.countries) { country in
                    GeographySelectionChip(
                        .init(
                            title: country.title,
                            icon: flag(for: country.id),
                            isSelected: country.id == model.selectedCountryID,
                            action: { onSelect(country.id) }
                        )
                    )
                }
            }
        }
    }

    private func flag(for regionCode: String) -> String {
        let scalars = regionCode.uppercased().unicodeScalars.compactMap {
            UnicodeScalar(127_397 + $0.value)
        }
        return scalars.count == 2 ? String(String.UnicodeScalarView(scalars)) : "🌿"
    }
}
