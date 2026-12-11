//
//  HeroHeaderModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/07/2026.
//

import Foundation
import SwiftUI
public struct HeroHeaderModel {
    let imageURL: URL?
    let placeholder: Image
    let title: String
    let scientificName: String
    let description: String
    public init(imageURL: URL?, placeholder: Image, title: String, scientificName: String, description: String) {
        self.imageURL = imageURL
        self.placeholder = placeholder
        self.title = title
        self.scientificName = scientificName
        self.description = description
    }
}
