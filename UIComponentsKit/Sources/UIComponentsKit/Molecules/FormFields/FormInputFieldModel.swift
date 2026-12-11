//
//  FormInputFieldModel.swift
//  UIComponentsKit
//
//  Created by belal medhat on 07/01/2026.
//

import SwiftUI

@Observable
public final class FormInputFieldModel {
    let header: FormInputHeaderModel
    public let body: FormInputBodyModel
    let type: FormInputTypes
    public init(header: FormInputHeaderModel,
         body: FormInputBodyModel,
         type: FormInputTypes) {
        self.header = header
        self.body = body
        self.type = type
    }
}

@Observable
public final class FormInputHeaderModel {
    let title: String
    let style: BasicInputFieldStyles
    public init(header: String, headerStyle: BasicInputFieldStyles) {
        self.title = header
        self.style = headerStyle
    }
}

@Observable
public final class FormInputBodyModel {
    public let model: BasicInputFieldModel
    let style: BasicInputFieldStyles
    public init(model: BasicInputFieldModel,
         style: BasicInputFieldStyles) {
        self.model = model
        self.style = style
    }
}

