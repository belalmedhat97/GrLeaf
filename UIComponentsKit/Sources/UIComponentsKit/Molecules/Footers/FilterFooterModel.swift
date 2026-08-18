//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/08/2026.
//

import Foundation
public struct FilterFooterModel {
    let resetBtn: BasicButtonModel
    let applyBtn: BasicButtonModel
    public var onReset: () -> Void
    public var onApply: () -> Void
    public init(resetBtn: BasicButtonModel,
                applyBtn: BasicButtonModel,
                onReset: @escaping () -> Void,
                onApply: @escaping () -> Void) {
        self.resetBtn = resetBtn
        self.applyBtn = applyBtn
        self.onReset = onReset
        self.onApply = onApply
    }
}
