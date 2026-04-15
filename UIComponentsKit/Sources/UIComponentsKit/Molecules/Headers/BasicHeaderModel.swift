//
//  RegisterHeaderModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 14/01/2026.
//

import Foundation

public enum BasicHeaderItemAlignment {
    case leading
    case center
    case trailing
}

public struct BasicHeaderModel {
    var roundedImageModel: RoundedImageModel?
    var imageAlignment: BasicHeaderItemAlignment
    var primarylabelModel: BasicLabelModel
    var primaryLabelAlignment: BasicHeaderItemAlignment
    var secondarylabelModel: BasicLabelModel
    var secondaryLabelAlignment: BasicHeaderItemAlignment

    public init(
        roundedImageModel: RoundedImageModel? = nil,
        imageAlignment: BasicHeaderItemAlignment = .center,
        primarylabelModel: BasicLabelModel,
        primaryLabelAlignment: BasicHeaderItemAlignment = .center,
        secondarylabelModel: BasicLabelModel,
        secondaryLabelAlignment: BasicHeaderItemAlignment = .center
    ) {
        self.roundedImageModel = roundedImageModel
        self.imageAlignment = imageAlignment
        self.primarylabelModel = primarylabelModel
        self.primaryLabelAlignment = primaryLabelAlignment
        self.secondarylabelModel = secondarylabelModel
        self.secondaryLabelAlignment = secondaryLabelAlignment
    }
}
