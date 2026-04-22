//
//  EmailVerificationDataProvider.swift
//  GrLeaf
//
//  Created by belal medhat on 19/03/2026.
//

import Foundation
import NetworkKit
protocol EmailVerificationDataProvider {
    func getStatus(for email: String) async throws -> EmailVerificationDTO
    func sendVerification(for email: String) async throws -> Void }
extension RequestManager: EmailVerificationDataProvider {
    func getStatus(for email: String) async throws -> EmailVerificationDTO {
        let response: APIResponse<EmailVerificationDTO> = try await perform(EmailVerificationRoute.status(email))
        switch response {
        case .success(let dto):
            return dto
        case .failure(let error):
            throw ErrorMapper.map(error)
        }
    }
    
    func sendVerification(for email: String) async throws -> Void {
        let response: APIResponse<EmptyDTO> = try await perform(EmailVerificationRoute.verify(email))
        switch response {
        case .success:
            return 
        case .failure(let error):
            throw ErrorMapper.map(error) // ✅ convert ONCE here

        }
    }
    
}
