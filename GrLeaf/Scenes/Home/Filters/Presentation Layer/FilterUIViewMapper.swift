//
//  FilterUIViewMapper.swift
//  GrLeaf
//
//  Created by belal medhat on 10/08/2026.
//

import Foundation
import UIComponentsKit

struct FilterUIMapper {
    static func getFilterData(for type: SeeAllPageType) -> FilterPageModel {
        let headerModel = BasicLabelModel(text: "", style: .headline2)
        let footerModel = FilterFooterModel(
            resetBtn: BasicButtonModel(title: "Reset", style: .destroy),
            applyBtn: BasicButtonModel(title: "Apply", style: .primary),
            onReset: { print("Cancel tapped") },
            onApply: { print("Apply tapped") }
        )
        
        var sections: [FilterSectionInfo]
        switch type {
        case .plant:
            sections = getPlantsFilterConfig()
        case .family:
            sections = getSpeciesFiltersConfig()
        }
        
        let pageModel = FilterPageModel(
            header: headerModel,
            sections: sections,
            footer: footerModel
        )  
        return pageModel
    }
    
    // MARK: - Species Filter Configuration
    private static func getSpeciesFiltersConfig() -> [FilterSectionInfo] {
        let sections = [
            FilterSectionInfo(
                id: "growth_rate",
                title: "Growth Rate",
                options: [
                    FilterOption(id: "gr_any", label: "Any", value: nil, queryType: .filter),
                    FilterOption(id: "gr_slow", label: "Slow", value: "slow", queryType: .filter),
                    FilterOption(id: "gr_med", label: "Moderate", value: "medium", queryType: .filter),
                    FilterOption(id: "gr_rapid", label: "Rapid", value: "rapid", queryType: .filter)
                ],
                selectedOptionID: "gr_any"
            ),
            FilterSectionInfo(
                id: "light",
                title: "Light Requirements",
                options: [
                    FilterOption(id: "light_any", label: "Any", value: nil, queryType: .filter),
                    FilterOption(id: "light_low", label: "Low Light (1-3)", value: "2", queryType: .filter),
                    FilterOption(id: "light_med", label: "Medium Light (4-7)", value: "5", queryType: .filter),
                    FilterOption(id: "light_high", label: "Bright Light (8-10)", value: "9", queryType: .filter)
                ],
                selectedOptionID: "light_any"
            ),
            FilterSectionInfo(
                id: "edible",
                title: "Edibility",
                options: [
                    FilterOption(id: "ed_any", label: "All", value: nil, queryType: .filter),
                    FilterOption(id: "ed_true", label: "Edible Only", value: "true", queryType: .filter),
                    FilterOption(id: "ed_false", label: "Non-Edible", value: "false", queryType: .filter)
                ],
                selectedOptionID: "ed_any"
            ),
            FilterSectionInfo(
                id: "toxicity",
                title: "Pet Safety / Toxicity",
                options: [
                    FilterOption(id: "tox_any", label: "Any", value: nil, queryType: .filter),
                    FilterOption(id: "tox_none", label: "Pet-Safe (None)", value: "none", queryType: .filter),
                    FilterOption(id: "tox_high", label: "Exclude Highly Toxic", value: "high", queryType: .filterNot)
                ],
                selectedOptionID: "tox_any"
            )
        ]
        return sections
    }
    
    // MARK: - Plants Filter Configuration
    private static func getPlantsFilterConfig() -> [FilterSectionInfo] {
        let sections = [
            FilterSectionInfo(
                id: "indoor",
                title: "Environment",
                options: [
                    FilterOption(id: "env_any", label: "Any", value: nil, queryType: .filter),
                    FilterOption(id: "env_indoor", label: "Indoor Only", value: "true", queryType: .filter),
                    FilterOption(id: "env_outdoor", label: "Outdoor Only", value: "false", queryType: .filter)
                ],
                selectedOptionID: "env_any"
            ),
            FilterSectionInfo(
                id: "status",
                title: "Plant Status",
                options: [
                    FilterOption(id: "st_any", label: "All", value: nil, queryType: .filter),
                    FilterOption(id: "st_established", label: "Established", value: "established", queryType: .filter),
                    FilterOption(id: "st_bare_root", label: "Bare Root", value: "bare_root", queryType: .filter)
                ],
                selectedOptionID: "st_any"
            ),
            FilterSectionInfo(
                id: "growth_habit",
                title: "Plant Type / Size",
                options: [
                    FilterOption(id: "gh_any", label: "Any", value: nil, queryType: .filter),
                    FilterOption(id: "gh_herb", label: "Herbaceous / Small", value: "herb", queryType: .filter),
                    FilterOption(id: "gh_shrub", label: "Shrub / Medium", value: "shrub", queryType: .filter),
                    FilterOption(id: "gh_tree", label: "Tree / Large", value: "tree", queryType: .filter)
                ],
                selectedOptionID: "gh_any"
            )
        ]
        return sections
    }
}

extension FilterPageModel {
    /// Converts selections directly into a Key-Value Dictionary
    func toQueryParameters() -> [String: String] {
        var params: [String: String] = [:]
        
        for section in sections {
            guard let selectedOption = section.options.first(where: { $0.id == section.selectedOptionID }),
                  let value = selectedOption.value else {
                continue
            }
            
            let key: String
            switch selectedOption.queryType {
            case .filter:
                key = "filter[\(section.id)]"
            case .filterNot:
                key = "filter_not[\(section.id)]"
            }
            
            params[key] = value
        }
        
        return params
    }
}
