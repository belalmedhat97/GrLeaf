//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/07/2026.
//

import Foundation
public struct AboutCardModel {
    let description: String?
    let observationsTitle: String
    let observations: String
    let authorTitle: String
    let author: String
    let BibliographyTitle: String
    let Bibliography: String
    public init(description: String? = nil,
                observationsTitle: String,
                observations: String,
                authorTitle: String,
                author: String,
                BibliographyTitle: String,
                Bibliography: String) {
        self.description = description
        self.observationsTitle = observationsTitle
        self.observations = observations
        self.authorTitle = authorTitle
        self.author = author
        self.BibliographyTitle = BibliographyTitle
        self.Bibliography = Bibliography
    }
}
