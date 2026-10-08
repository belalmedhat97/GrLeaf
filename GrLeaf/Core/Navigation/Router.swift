//
//  Coordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 08/02/2026.
//

import Foundation
import SwiftUI

@MainActor
protocol AppRouter<screens, sheets>: AnyObject {
    associatedtype screens: Hashable
    associatedtype sheets: Identifiable, Hashable

    var path: NavigationPath { get set }
    var sheet: sheets? { get set }
    var sheetDismissAction: ((SheetResult<Any>) -> Void)? { get set }

    func push(_ screen: screens)
    func pop()
    func popToRoot()
    func resetPath()
    
    func presentSheet(_ screen: sheets, onDismiss: ((SheetResult<Any>) -> Void)?)
    func dismissSheet(_ info: SheetResult<Any>)

}

enum SheetResult<Value> {
    case success(Value)
    case cancelled
}

extension AppRouter {
    func push(_ screen: screens) {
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

    func presentSheet(_ screen: sheets, onDismiss: ((SheetResult<Any>) -> Void)? = nil) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    
    func dismissSheet(_ info: SheetResult<Any>) {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?(info)
    }
}
enum Screens: Hashable {
    case auth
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
final class Router: @MainActor AppRouter {
    typealias screens = Screens
    typealias sheets = Sheets
    
    var path = NavigationPath()
    var sheet: sheets?
    internal var sheetDismissAction: ((SheetResult<Any>) -> Void)?

    // MARK: - Stack Navigation
    
    func push(_ screen: screens) {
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
    
    func presentSheet(_ screen: sheets, onDismiss: ((SheetResult<Any>) -> Void)? = nil) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    
    func dismissSheet(_ info: SheetResult<Any>) {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?(info)
    }
}


@Observable
class HomeRouter: AppRouter {
    // Push State
    typealias screens = Screens
    typealias sheets = Sheets
    
    var path = NavigationPath()
    var sheet: Sheets?
    internal var sheetDismissAction: ((SheetResult<Any>) -> Void)?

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
    func presentSheet(_ screen: sheets, onDismiss: ((SheetResult<Any>) -> Void)? = nil) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    
    func dismissSheet(_ info: SheetResult<Any>) {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?(info)
    }
}

@Observable
class AuthRouter: AppRouter {
    // Push State
    typealias screens = Screens
    typealias sheets = Sheets
    
    var path = NavigationPath()
    var sheet: Sheets?
    internal var sheetDismissAction: ((SheetResult<Any>) -> Void)?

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
    func presentSheet(_ screen: sheets, onDismiss: ((SheetResult<Any>) -> Void)? = nil) {
        self.sheet = screen
        self.sheetDismissAction = onDismiss
    }
    
    func dismissSheet(_ info: SheetResult<Any>) {
        self.sheet = nil
        let action = sheetDismissAction
        self.sheetDismissAction = nil
        action?(info)
    }
}

@Observable
class FeedsRouter: AppRouter {
    typealias screens = FeedsRoutes
    typealias sheets = FeedsSheets
    
    var path = NavigationPath()
    var sheet: sheets?
    var sheetDismissAction: ((SheetResult<Any>) -> Void)?
}


@Observable
class MainTabViewRouter: AppRouter {
    typealias screens = FeedsRoutes
    typealias sheets = FeedsSheets
    
    var path = NavigationPath()
    var explorePath = NavigationPath()
    var sheet: sheets?
    var sheetDismissAction: ((SheetResult<Any>) -> Void)?
}
