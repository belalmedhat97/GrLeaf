import Foundation

public enum ExploreSelection {
    case plant(FeaturedCardModel)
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
