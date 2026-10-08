//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 01/08/2026.
//

import Foundation
public struct SeeAllHeaderModel {
    let title: BasicLabelModel
    public var plantsCounter: PlantsCounterModel?

    public init(
        title: BasicLabelModel,
        plantsCounter: PlantsCounterModel? = nil
    ) {
        self.title = title
        self.plantsCounter = plantsCounter
    }
}
