//
//  RemoteImageModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/05/2026.
//

import Foundation
import SwiftUI
public final class RemoteImageModel {
    let url: URL?
    let size: CGSize
    let placeholder: Image

    public init(url: URL?, size: CGSize = .zero, placeholder: Image) {
        self.url = url
        self.size = size
        self.placeholder = placeholder
    }
}
