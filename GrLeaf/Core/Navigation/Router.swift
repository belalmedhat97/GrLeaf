//
//  Coordinator.swift
//  GrLeaf
//
//  Created by belal medhat on 08/02/2026.
//

import Foundation
import SwiftUI
@MainActor
protocol AppRouter {
    var path: NavigationPath { get set }
    var sheet: SheetScreens? { get set }
    func push(_ screen: Screens)
    func pop()
    func popToRoot()

    func presentSheet(
        _ screen: SheetScreens,
        onDismiss: @escaping (SheetResult?) -> Void
    )
    func dismissSheet(with result: SheetResult?)
}
enum SheetResult {
    

}
enum Screens: Hashable {
    case register
    case onboarding
    case forgotPassword
}
enum SheetScreens: Identifiable, Hashable {
    case forgotPassword

    var id: String {
        switch self {
        case .forgotPassword: return "forgotPassword"
        }
    }
}


@MainActor
@Observable
final class Router: AppRouter {

    var path = NavigationPath()
    var sheet: SheetScreens?

    private var dismissCompletion: ((SheetResult?) -> Void)?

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

    // MARK: - Sheet Navigation

    func presentSheet(
        _ screen: SheetScreens,
        onDismiss: @escaping (SheetResult?) -> Void
    ) {
        dismissCompletion = onDismiss
        sheet = screen
    }

    func dismissSheet(with result: SheetResult? = nil) {
        dismissCompletion?(result)
        dismissCompletion = nil
        sheet = nil
    }
}
