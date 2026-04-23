//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 11/03/2026.
//

import SwiftUI
@Observable
public class BasicToastModel {
    @ObservationIgnored
    var text: String
    @ObservationIgnored
    var type: ToastType
    public var isShowing: Bool = false

    public init(text: String = "", type: ToastType = .success) {
        self.text = text
        self.type = type
    }
    
    public func set(text: String, type: ToastType) {
        self.text = text
        self.type = type
    }
}

public enum ToastType {
    case success
    case error
    case info

    var icon: ImageResource {
        switch self {
        case .success: return .checkmarkCircleFill // replace with your assets
        case .error: return .xmarkOctagon
        case .info: return .inboxGreen
        }
    }

    var fontColor: Color {
        switch self {
        case .success, .info: return .white
        case .error: return .red
        }
    }
    
    var iconColor: Color {
        switch self {
        case .success: return .green
        case .info: return .yellow
        case .error: return .red
        }
    }

    var haptic: UINotificationFeedbackGenerator.FeedbackType {
        switch self {
        case .success: return .success
        case .error: return .error
        case .info: return .warning
        }
    }
}
