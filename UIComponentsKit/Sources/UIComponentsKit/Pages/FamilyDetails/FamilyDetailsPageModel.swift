//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 20/08/2026.
//

import Foundation
@Observable
public class FamilyDetailsPageModel {
    let header: FamilyHeaderModel
    public var state: ViewState<FamilyDetailsSectionModel<FeaturedCardModel>> = .idle
    public var plantsCounterState: ViewState<PlantsCounterModel> = .idle

    public init(header: FamilyHeaderModel) {
        self.header = header
    }
}
