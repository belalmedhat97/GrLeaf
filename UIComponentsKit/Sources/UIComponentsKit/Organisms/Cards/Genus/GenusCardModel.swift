//
//  GenusCardModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/09/2026.
//

import Foundation
public struct GenusCardModel: Hashable {
    let genusName: String
    let familyName: String
    public init(genusName: String,
                familyName: String) {
        self.genusName = genusName
        self.familyName = familyName
    }
}
