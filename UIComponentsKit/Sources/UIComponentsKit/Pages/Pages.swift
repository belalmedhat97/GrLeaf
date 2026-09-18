//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import SwiftUI
public enum Pages {
    public enum Screens {
        @MainActor public static func plant(_ model: PlantDetailsPageModel) -> some View {
            PlantDetailsPage(model)
        }
        
        @MainActor public static func seeAll<Item: Hashable, Content: View>(_ model: SeeAllPageModel<Item>,
                                                                            cell: @escaping (Item) -> Content) -> some View {
            SeeAllPage(model, cell: cell)
        }
        
        @MainActor public static func familyDetails(_ model: FamilyDetailsPageModel) -> some View {
            FamilyDetailsPage(model)
        }
        
        @MainActor public static func explore(_ model: ExplorePageModel) -> some View {
            ExplorePage(model)
        }
    }
    public enum Sheets {
        @MainActor public static func filter(_ model: FilterPageModel) -> some View {
            FilterPage(model)
        }
    }
    
}
