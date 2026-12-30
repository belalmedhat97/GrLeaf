//
//  TDWGResolverError.swift
//  GrLeaf
//
//  Created by belal medhat.
//

import Foundation

enum TDWGResolverError: LocalizedError {

    case invalidLevel
    case resourceNotFound(String)

    var errorDescription: String? {

        switch self {

        case .invalidLevel:
            return "Only TDWG Level 3 and Level 4 are supported."

        case .resourceNotFound(let fileName):
            return "TDWG resource '\(fileName).geojson' was not found in the app bundle."
        }
    }
}
