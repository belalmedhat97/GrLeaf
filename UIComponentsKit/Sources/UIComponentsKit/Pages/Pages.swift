//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 23/07/2026.
//

import SwiftUI
public enum Pages {
    public enum Details {
        @MainActor public static func plant(_ model: PlantDetailsPageModel) -> some View {
            PlantDetailsPage(model)
        }
    }
}
