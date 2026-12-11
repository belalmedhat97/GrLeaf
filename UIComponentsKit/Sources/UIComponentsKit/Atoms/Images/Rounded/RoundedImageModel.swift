//
//  RoundedImageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/12/2025.
//

import SwiftUI

public final class RoundedImageModel {
    let image: ImageResource
    let size: CGSize
    let cornerRadius: CGFloat
    let backgroundSize: CGSize
    let backgroundColor: Color
    public init(image: ImageResource, imageSize: CGSize, cornerRadius: CGFloat, backgroundSize: CGSize, backgroundColor: Color) {
        self.image = image
        self.size = imageSize
        self.cornerRadius = cornerRadius
        self.backgroundSize = backgroundSize
        self.backgroundColor = backgroundColor
    }
}
