//
//  PlantsCounter.swift
//  UIComponentsKit
//
//  Created by belal medhat.
//

import SwiftUI

public struct PlantsCounterModel {
    let count: Int
    let isLoading: Bool
    let accessibilityLabel: String

    public init(count: Int, isLoading: Bool, accessibilityLabel: String) {
        self.count = count
        self.isLoading = isLoading
        self.accessibilityLabel = accessibilityLabel
    }
}

struct PlantsCounter: View {
    private let model: PlantsCounterModel

    init(_ model: PlantsCounterModel) {
        self.model = model
    }

    var body: some View {
        if model.isLoading {
            ProgressView()
                .controlSize(.small)
        } else {
            PlantCountBadge(
                count: model.count,
                accessibilityLabel: model.accessibilityLabel
            )
        }
    }
}
