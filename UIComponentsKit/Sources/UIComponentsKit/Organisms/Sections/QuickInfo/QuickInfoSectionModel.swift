//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 22/07/2026.
//

import Foundation
public struct QuickInfoSectionModel {
    let header: SectionTitleModel
    let info: [QuickInfoModel]
    public init(header: SectionTitleModel, info: [QuickInfoModel]) {
        self.header = header
        self.info = info
    }
}
