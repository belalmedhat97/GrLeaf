//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/08/2026.
//

import Foundation
public enum TrefleQueryType {
    case filter
    case filterNot
}

public struct FilterOption: Identifiable, Equatable {
    public let id: String
    public let label: String
    public let value: String?
    public let queryType: TrefleQueryType
    public init(id: String, label: String, value: String?, queryType: TrefleQueryType) {
        self.id = id
        self.label = label
        self.value = value
        self.queryType = queryType
    }
}

public struct FilterSectionInfo: Identifiable {
    public let id: String
    public let title: String
    public let options: [FilterOption]
    public var selectedOptionID: String
    public init(id: String, title: String, options: [FilterOption], selectedOptionID: String) {
        self.id = id
        self.title = title
        self.options = options
        self.selectedOptionID = selectedOptionID
    }
}
