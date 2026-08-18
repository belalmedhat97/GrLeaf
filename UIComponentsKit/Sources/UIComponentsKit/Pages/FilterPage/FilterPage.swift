//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/08/2026.
//

import SwiftUI

struct FilterPage: View {
    @Bindable var model: FilterPageModel
    init(_ model: FilterPageModel) {
        self.model = model
    }
    var body: some View {
        VStack(spacing: 0) {
            HStack() {
                BasicLabel(model.header)
                Spacer()
            }.padding(.horizontal, 10)
            FilterGroupedSections(sections: $model.sections)
            Spacer(minLength: 16)
            FilterFooter(model.footer)
        }
        .background(Color.white)
    }
}



#Preview("Species Filter Page") {
    let previewHeaderModel = BasicLabelModel(text: "", style: .headline2)
    
    let previewSections = [
        FilterSectionInfo(
            id: "growth_rate",
            title: "Care Level (Growth Rate)",
            options: [
                FilterOption(id: "care_any", label: "Any", value: nil, queryType: .filter),
                FilterOption(id: "care_easy", label: "Easy (Slow)", value: "slow", queryType: .filter),
                FilterOption(id: "care_mod", label: "Moderate", value: "medium", queryType: .filter),
                FilterOption(id: "care_hard", label: "Challenging", value: "rapid", queryType: .filter)
            ],
            selectedOptionID: "care_easy"
        ),
        FilterSectionInfo(
            id: "light",
            title: "Light Requirements",
            options: [
                FilterOption(id: "light_any", label: "Any", value: nil, queryType: .filter),
                FilterOption(id: "light_low", label: "Low (1-3)", value: "2", queryType: .filter),
                FilterOption(id: "light_med", label: "Medium (4-7)", value: "5", queryType: .filter),
                FilterOption(id: "light_bright", label: "Bright (8-10)", value: "9", queryType: .filter)
            ],
            selectedOptionID: "light_med"
        ),
        FilterSectionInfo(
            id: "toxicity",
            title: "Safety / Toxicity",
            options: [
                FilterOption(id: "tox_any", label: "Any", value: nil, queryType: .filter),
                FilterOption(id: "tox_safe", label: "Pet-Safe (None)", value: "none", queryType: .filter),
                FilterOption(id: "tox_toxic", label: "Exclude Highly Toxic", value: "high", queryType: .filterNot)
            ],
            selectedOptionID: "tox_safe"
        ),
        FilterSectionInfo(
            id: "edible",
            title: "Edibility",
            options: [
                FilterOption(id: "ed_any", label: "All", value: nil, queryType: .filter),
                FilterOption(id: "ed_yes", label: "Edible Only", value: "true", queryType: .filter),
                FilterOption(id: "ed_no", label: "Non-Edible", value: "false", queryType: .filter)
            ],
            selectedOptionID: "ed_any"
        )
    ]
    
    let previewFooterModel = FilterFooterModel(
        resetBtn: BasicButtonModel(title: "Reset", style: .destroy),
        applyBtn: BasicButtonModel(title: "Apply", style: .primary),
        onReset: { print("Cancel tapped") },
        onApply: { print("Apply tapped") }
    )
    
    let pageModel = FilterPageModel(
        header: previewHeaderModel,
        sections: previewSections,
        footer: previewFooterModel
    )
    
    FilterPage(pageModel)
    
}
