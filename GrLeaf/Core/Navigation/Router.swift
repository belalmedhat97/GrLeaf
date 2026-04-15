//
//  Coordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 08/02/2026.
//

import Foundation
import SwiftUI
@MainActor

// For NavigationStack (Push/Pop)
protocol PushRouter: AnyObject {
    var path: NavigationPath { get set }
    func push(_ screen: Screens)
    func pop()
    func popToRoot()
}

// For Modals (Sheets/Full Screen Covers)
protocol PresentRouter: AnyObject {
    var sheet: Sheets? { get set }
    func presentSheet(_ screen: Sheets, onDismiss: (() -> Void)?)
    func dismissSheet()
}

protocol AppRouter {
    var path: NavigationPath { get set }
    var sheet: Sheets? { get set }
    func push(_ screen: Screens)
    func pop()
    func popToRoot()
    func resetPath()
    
    func presentSheet(_ screen: Sheets, onDismiss: (() -> Void)?)
    func dismissSheet()
}

enum Screens: Hashable {
    case register
    case onboarding
    case forgotPassword
    case home
}
enum Sheets: Identifiable, Hashable {
    case emailVerification(email: String)
    
    var id: String {
        switch self {
        case .emailVerification: return "emailVerification"
        }
    }
}


@MainActor
@Observable
final class Router: AppRouter {
    
    var path = NavigationPath()
    var sheet: Sheets?
    private var sheetDismissAction: (() -> Void)?

    // MARK: - Stack Navigation
    
    func push(_ screen: Screens) {
        path.append(screen)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func resetPath() {
        path = NavigationPath()
    }
    // MARK: - Sheet Navigation
    
    func presentSheet(_ screen: Sheets, onDismiss: (() -> Void)? = nil) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    
    func dismissSheet() {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?()
    }
}


@Observable
class HomeRouter: PushRouter, PresentRouter {
    // Push State
    var path = NavigationPath()
    var sheet: Sheets?
    private var sheetDismissAction: (() -> Void)?

    // Push Logic
    func push(_ screen: Screens) {
        path.append(screen)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func resetPath() {
            path = NavigationPath()
}
    // Presentation Logic
    func presentSheet(_ screen: Sheets, onDismiss: (() -> Void)?) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    func dismissSheet() {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?()
    }
}

@Observable
class AuthRouter: PushRouter, PresentRouter {
    // Push State
    var path = NavigationPath()
    var sheet: Sheets?
    private var sheetDismissAction: (() -> Void)?

    // Push Logic
    func push(_ screen: Screens) {
        path.append(screen)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func resetPath() {
        path = NavigationPath()
    }
    // Presentation Logic
    func presentSheet(_ screen: Sheets, onDismiss: (() -> Void)?) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    func dismissSheet() {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?()
    }
}
