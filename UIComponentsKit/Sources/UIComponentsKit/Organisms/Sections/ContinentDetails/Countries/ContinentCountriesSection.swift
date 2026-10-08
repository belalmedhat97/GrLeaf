//
//  ContinentCountriesSection.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//



import SwiftUI

struct ContinentCountriesSection: View {
    private let model: ContinentCountriesSectionModel

    init(_ model: ContinentCountriesSectionModel) {
        self.model = model
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Tokens.Layout.size(.twelve)) {
            Text(model.title)
                .font(.title2.bold())

            switch model.state {
            case .idle, .loading:
                CountryPillSkeleton()
            case .loaded(let countries):
                CountryPillSelector(
                    .init(
                        countries: countries,
                        selectedCountryID: model.selectedCountryID,
                        allCountriesTitle: model.allCountriesTitle
                    ),
                    onSelect: model.onSelectCountry
                )
            case .failed(let error), .empty(let error):
                ViewStateCard(error)
            }
        }
    }
}
