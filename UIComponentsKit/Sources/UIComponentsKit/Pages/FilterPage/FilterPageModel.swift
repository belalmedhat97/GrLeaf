//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/08/2026.
//

import Foundation
@Observable
public class FilterPageModel {
    let header: BasicLabelModel
    public var sections: [FilterSectionInfo]
    public var footer: FilterFooterModel

    public init(header: BasicLabelModel,
         sections: [FilterSectionInfo],
         footer: FilterFooterModel) {
        self.header = header
        self.sections = sections
        self.footer = footer
    }
}

extension FilterPageModel {
    /// Updates `selectedOptionID` for each section based on incoming query parameters.
    public func applySelectedParameters(_ params: [String: String]) {
        for index in sections.indices {
            let section = sections[index]
            
            // Search for matching parameter keys (e.g., "filter[growth_rate]" or "filter_not[toxicity]")
            let filterKey = "filter[\(section.id)]"
            let filterNotKey = "filter_not[\(section.id)]"
            
            if let activeValue = params[filterKey] ?? params[filterNotKey] {
                // Find option matching active value
                if let matchingOption = section.options.first(where: { $0.value == activeValue }) {
                    sections[index].selectedOptionID = matchingOption.id
                }
            } else {
                // Default back to "Any" / nil option if parameter isn't present
                if let defaultOption = section.options.first(where: { $0.value == nil }) {
                    sections[index].selectedOptionID = defaultOption.id
                }
            }
        }
    }
}
