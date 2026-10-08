//
//  ContinentCountriesSectionModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/10/2026.
//


public struct ContinentCountriesSectionModel {
    let title: String
    let allCountriesTitle: String
    let state: ViewState<[SelectionMenuOption]>
    let selectedCountryID: String?
    let onSelectCountry: (String?) -> Void

    public init(
        title: String,
        allCountriesTitle: String,
        state: ViewState<[SelectionMenuOption]>,
        selectedCountryID: String?,
        onSelectCountry: @escaping (String?) -> Void
    ) {
        self.title = title
        self.allCountriesTitle = allCountriesTitle
        self.state = state
        self.selectedCountryID = selectedCountryID
        self.onSelectCountry = onSelectCountry
    }
}
