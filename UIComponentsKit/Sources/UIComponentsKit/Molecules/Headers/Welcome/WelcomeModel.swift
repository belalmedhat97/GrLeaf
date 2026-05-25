//
//  WelcomeModel.swift
//  GrLeaf
//
//  Created by belal medhat on 25/04/2026.
//

import Foundation
public enum WelcomeHeaderItemAlignment {
    case leading
    case center
    case trailing
}

public struct WelcomeModel {
    var circularImageModel: CircularImageModel?
    var primarylabelModel: BasicLabelModel
    var secondarylabelModel: BasicLabelModel

    public init(
        circularImageModel: CircularImageModel? = nil,
        primarylabelModel: BasicLabelModel,
        secondarylabelModel: BasicLabelModel,
    ) {
        self.circularImageModel = circularImageModel
        self.primarylabelModel = primarylabelModel
        self.secondarylabelModel = secondarylabelModel
    }
}
