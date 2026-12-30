//
//  ForgotPasswordDependencies.swift
//  GrLeaf
//
//  Created by belal medhat on 09/06/2026.
//

import Foundation
import NetworkKit
import UIComponentsKit
protocol ForgotPasswordDependencies {
    var forgotPasswordUseCase: ForgotPasswordUseCase { get }
    var toastManager: ToastManager { get }
}

struct ForgotPasswordDependenciesImpl: ForgotPasswordDependencies {
    var forgotPasswordUseCase: ForgotPasswordUseCase {
        let forgotPasswordRepository = ForgotPasswordRepositoryImpl(provider: ForgotPasswordDataProviderImpl(client: appContainer.client))
        return ForgotPasswordUseCaseImpl(forgotPasswordRepository: forgotPasswordRepository)
    }

    var toastManager: ToastManager {
        appContainer.toastManager
    }
    
    let appContainer: AppDependencies
    init(appContainer: AppDependencies) {
        self.appContainer = appContainer
    }
}
