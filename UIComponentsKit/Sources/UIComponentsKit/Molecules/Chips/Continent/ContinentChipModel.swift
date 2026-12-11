//
//  ContinentChipModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 05/10/2026.
//


import SwiftUI
import Foundation

public enum Continent: String, CaseIterable, Identifiable, Sendable {
    case africa
    case antarctica
    case asia
    case europe
    case northAmerica
    case southAmerica
    case oceania

    public var id: Self { self }

    public var tdwgLevel1Codes: Set<String> {
        switch self {
        case .europe:
            ["1"]
        case .africa:
            ["2"]
        case .asia:
            ["3", "4"]
        case .oceania:
            ["5", "6"]
        case .northAmerica:
            ["7"]
        case .southAmerica:
            ["8"]
        case .antarctica:
            ["9"]
        }
    }

    public var title: String {
        switch self {
        case .africa:
            "Africa"
        case .antarctica:
            "Antarctica"
        case .asia:
            "Asia"
        case .europe:
            "Europe"
        case .northAmerica:
            "North America"
        case .southAmerica:
            "South America"
        case .oceania:
            "Oceania"
        }
    }

    var color: Color {
        switch self {
        case .africa:
            .orange
        case .antarctica:
            .cyan
        case .asia:
            .red
        case .europe:
            .blue
        case .northAmerica:
            .purple
        case .southAmerica:
            .green
        case .oceania:
            .indigo
        }
    }

    var imageName: ImageResource {
        switch self {
        case .africa:
                .africa
        case .antarctica:
                .antarctica
        case .asia:
                .asia
        case .europe:
                .europe
        case .northAmerica:
                .northAmerica
        case .southAmerica:
                .southAmerica
        case .oceania:
                .oceania
        }
    }
}
