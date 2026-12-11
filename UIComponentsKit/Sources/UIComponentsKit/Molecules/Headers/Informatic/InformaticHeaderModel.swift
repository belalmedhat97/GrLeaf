//
//  InformaticHeaderModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 16/06/2026.
//

import Foundation
public struct InformaticHeaderModel: Hashable {
    let label: String
    let value: String
    public init(label: String, value: String) {
        self.label = label
        self.value = value
    }
}
