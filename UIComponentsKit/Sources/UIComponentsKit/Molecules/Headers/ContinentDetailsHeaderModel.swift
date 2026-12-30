//
//  ContinentDetailsHeaderModel.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

public struct ContinentDetailsHeaderModel {
    let continent: Continent
    let eyebrow: String
    let title: String
    let subtitle: String

    public init(
        continent: Continent,
        eyebrow: String,
        title: String,
        subtitle: String
    ) {
        self.continent = continent
        self.eyebrow = eyebrow
        self.title = title
        self.subtitle = subtitle
    }
}
