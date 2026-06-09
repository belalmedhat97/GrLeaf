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
}

struct ForgotPasswordDependenciesImpl: ForgotPasswordDependencies {
    var forgotPasswordUseCase: ForgotPasswordUseCase {
        let forgotPasswordRepository = ForgotPasswordRepositoryImpl(provider: provider)
        return ForgotPasswordUseCaseImpl(forgotPasswordRepository: forgotPasswordRepository)
    }
    private var provider: RequestManager
    init(client: NetworkClient) {
        self.provider = .init(client: client)
    }
}
