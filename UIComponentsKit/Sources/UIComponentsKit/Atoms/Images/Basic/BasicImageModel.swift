//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 29/12/2025.
//

import SwiftUI

public final class BasicImageModel {
    let image: ImageResource
    let size: CGSize
    let backgroundColor: Color
    public init(image: ImageResource, imageSize: CGSize, backgroundColor: Color = .clear) {
        self.image = image
        self.size = imageSize
        self.backgroundColor = backgroundColor
    }
}
