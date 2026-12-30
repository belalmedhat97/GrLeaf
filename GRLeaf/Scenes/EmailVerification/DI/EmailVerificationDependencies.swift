//
//  EmailVerificationDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 17/03/2026.
//

import NetworkKit
import UIComponentsKit

protocol EmailVerificationDependencies {
    var coordinator: AuthCoordinator { get }
    var emailVerificationUseCase: EmailVerificationUseCase { get }
    var toastManager: ToastManager { get }
    var email: String { get }
}

struct EmailVerificationDependenciesImpl: EmailVerificationDependencies {
    let coordinator: AuthCoordinator
    let emailVerificationUseCase: EmailVerificationUseCase
    let toastManager: ToastManager
    let email: String

    init(appContainer: AppDependencies, email: String) {
        let provider = EmailVerificationDataProviderImpl(client: appContainer.client)
        let repository = EmailVerificationRepositoryImpl(provider: provider)
        self.emailVerificationUseCase = EmailVerificationUseCaseImpl(repository: repository)
        self.coordinator = appContainer.authCoordinator
        self.toastManager = appContainer.toastManager
        self.email = email
    }
}
