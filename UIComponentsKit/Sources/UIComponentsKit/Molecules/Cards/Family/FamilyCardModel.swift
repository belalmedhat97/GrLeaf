//
//  FamilyCardModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/06/2026.
//

import Foundation

// Model for the family card molecule.
public struct FamilyCardModel: Hashable {
    public let id: Int
    public let name: String
    let commonName: String?
    public let slug: String
    public let division: String?
    public init(id: Int, name: String, commonName: String?, slug: String, division: String?) {
        self.id = id
        self.name = name
        self.commonName = commonName
        self.slug = slug
        self.division = division
    }
    
    var onlyNameExist: Bool {
        if commonName == nil && division == nil {
            true
        } else {
            false
        }
    }
}
