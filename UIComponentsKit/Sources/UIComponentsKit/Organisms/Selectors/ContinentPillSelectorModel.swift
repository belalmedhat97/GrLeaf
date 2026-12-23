//
//  ContinentPillSelectorModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

public struct ContinentPillSelectorModel {
    let continents: [Continent]
    let selectedContinent: Continent
    let onSelect: (Continent) -> Void

    public init(
        continents: [Continent],
        selectedContinent: Continent,
        onSelect: @escaping (Continent) -> Void
    ) {
        self.continents = continents
        self.selectedContinent = selectedContinent
        self.onSelect = onSelect
    }
}
