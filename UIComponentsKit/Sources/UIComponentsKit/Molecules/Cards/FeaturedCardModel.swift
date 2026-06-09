//
//  FeaturedCardModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/05/2026.
//

import Foundation
public struct FeaturedCardModel: Hashable {    
    let iconUrl: URL?
    let title: String

    public init(iconUrl: URL?, title: String) {
        self.iconUrl = iconUrl
        self.title = title
    }
}
