//
//  TDWGGeoJSON.swift
//  GrLeaf
//
//  Created by belal medhat on 29/09/2026.
//


import Foundation
// MARK: - Level 3

struct TDWGLevel3GeoJSON: Decodable, Sendable {

    let type: String
    let features: [Feature]

    struct Feature: Decodable, Sendable {

        let type: String
        let properties: Properties
        let geometry: TDWGGeometry

        struct Properties: Decodable, Sendable {

            let name: String
            let code: String
            let level1Code: Int

            enum CodingKeys: String, CodingKey {
                case name = "LEVEL3_NAM"
                case code = "LEVEL3_COD"
                case level1Code = "LEVEL1_COD"
            }
        }
    }
}

// MARK: - Level 4

struct TDWGLevel4GeoJSON: Decodable, Sendable {

    let type: String
    let features: [Feature]

    struct Feature: Decodable, Sendable {

        let type: String
        let properties: Properties
        let geometry: TDWGGeometry

        struct Properties: Decodable, Sendable {

            let isoCode: String
            let name: String
            let code: String
            let shortCode: String
            let level3Code: String
            let level1Code: Int

            enum CodingKeys: String, CodingKey {
                case isoCode = "ISO_Code"
                case name = "Level_4_Na"
                case code = "Level4_cod"
                case shortCode = "Level4_2"
                case level3Code = "Level3_cod"
                case level1Code = "Level1_cod"
            }
        }
    }
}
