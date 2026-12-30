//
//  ExplorePageAction.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import Foundation

public enum ExploreSelection {
    case plant(PlantCardModel)
    case genus(GenusCardModel)
    case family(FamilyCardModel)
    case continent(Continent)
}

public enum ExploreSection {
    case plants
    case genera
    case families
    case continents
}
