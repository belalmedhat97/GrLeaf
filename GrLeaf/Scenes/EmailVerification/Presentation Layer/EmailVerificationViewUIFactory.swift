//
//  EmailVerificationViewUIFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 14/03/2026.
//

import Foundation
import UIComponentsKit
enum EmailButtonType {
    case sendEmail
    case openEmailApp
}
enum EmailVerificationViewUIFactory {
    @MainActor
    static func getViewHeader() -> BasicHeaderModel {
        let roundedImageModel: RoundedImageModel = .init(image: Tokens.Icons.Objects.Generics.sentEmail,
                                                         imageSize: CGSize(width: 36,
                                                                           height: 36),
                                                         cornerRadius: Tokens.Layout.Components.appAvatarCornerRadius, backgroundSize: CGSize(width: Tokens.Layout.Components.appAvatarSize,
                                                                                                                                              height: Tokens.Layout.Components.appAvatarSize),
                                                         backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
        let primarylabelModel: BasicLabelModel
        let secondarylabelModel: BasicLabelModel
        
        primarylabelModel =  .init(text: "Verify your email",
                                   style: .primary,
                                   isMultiline: true)
        
        secondarylabelModel = .init(text: "We sent a verification link to your email address. Please open your inbox and verify your account before continuing.",
                                    style: .secondary,
                                    isMultiline: true)
        
        return BasicHeaderModel(roundedImageModel: roundedImageModel,
                                primarylabelModel: primarylabelModel,
                                secondarylabelModel: secondarylabelModel)
    }
    
    static func getInfoList() -> InfoListModel {
        let inboxIcon = RoundedImageModel.init(image: Tokens.Icons.Objects.Generics.inbox,
                                                         imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                                                                           height: Tokens.Layout.size(.sixteen)),
                                                         cornerRadius: Tokens.Layout.radius(.eight),
                                                         backgroundSize: CGSize(width: Tokens.Layout.Components.avatarThumb,
                                                                                height: Tokens.Layout.Components.avatarThumb),
                                                         backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
        let shieldIcon = RoundedImageModel.init(image: Tokens.Icons.Objects.Generics.shield,
                                                         imageSize: CGSize(width: Tokens.Layout.size(.sixteen),
                                                                           height: Tokens.Layout.size(.sixteen)),
                                                         cornerRadius: Tokens.Layout.radius(.eight),
                                                         backgroundSize: CGSize(width: Tokens.Layout.Components.avatarThumb,
                                                                                height: Tokens.Layout.Components.avatarThumb),
                                                         backgroundColor: Tokens.Colors.Backgrounds.lightGreen)
        let infoList = InfoListModel([
            InfoLabelModel(
                icon: inboxIcon,
                title: "Check your inbox",
                subtitle: "Open the email we sent and tap the verification link.",
                titleStyle: .body,
                subtitleStyle: .caption
            ),
            InfoLabelModel(
                icon: shieldIcon,
                title: "Didn't get it?",
                subtitle: "Check spam or promotions, or resend the email below.",
                titleStyle: .body,
                subtitleStyle: .caption
            )
        ])
        return infoList
    }
    
    static func getEmailButton(_ type: EmailButtonType) -> BasicButtonModel {
        var title: String = "Open Email App"
        var style: ButtonStyles = .primary
        switch type {
        case .openEmailApp:
            title = "Open Email App"
            style = .primary
        case .sendEmail:
            title = "Resend Verification Email"
            style = .secondary
        }
        return BasicButtonModel.init(title: title, style: style)
    }
    
    static func buildToast(message: String, type: ToastType) -> BasicToastModel {
        return .init(
                     text: "Reset link sent, check your email.",
                     type: .success)
    }
}
