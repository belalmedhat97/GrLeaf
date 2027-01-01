import SwiftUI

public protocol CollectionCardItem: Hashable {
    associatedtype Card: View

    @MainActor func card(onSelect: @escaping () -> Void) -> Card
}

extension PlantCardModel: CollectionCardItem {
    @MainActor public func card(onSelect: @escaping () -> Void) -> some View {
        Molecules.Cards.plant(self).onTapGesture(perform: onSelect)
    }
}

extension FamilyCardModel: CollectionCardItem {
    @MainActor public func card(onSelect: @escaping () -> Void) -> some View {
        Molecules.Cards.family(self).onTapGesture(perform: onSelect)
    }
}

extension GenusCardModel: CollectionCardItem {
    @MainActor public func card(onSelect: @escaping () -> Void) -> some View {
        Molecules.Cards.genus(self).onTapGesture(perform: onSelect)
    }
}

extension Continent: CollectionCardItem {
    @MainActor public func card(onSelect: @escaping () -> Void) -> some View {
        Molecules.Cards.continent(self) { onSelect() }
    }
}
