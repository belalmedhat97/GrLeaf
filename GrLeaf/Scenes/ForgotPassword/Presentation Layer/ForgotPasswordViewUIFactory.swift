//
//  ForgotPasswordUIFactory.swift
//  GrLeaf
//
//  Created by belal medhat on 02/03/2026.
//

import UIComponentsKit
import SwiftUI
enum ForgotPasswordUIFactory {
    static var getViewHeader:  BasicHeaderModel {
        var primarylabelModel: BasicLabelModel
        var secondarylabelModel: BasicLabelModel
        primarylabelModel =  .init(text: "Forgot Password?",
                                       style: .primary,
                                       isMultiline: true)
            
            secondarylabelModel = .init(text: "Don't worry! It happens. Please enter the email address associated with your account.",
                                        style: .secondary,
                                        isMultiline: true,
                                        multilineTextAlignment: .leading)
        
        return BasicHeaderModel(primarylabelModel: primarylabelModel,
                                primaryLabelAlignment: .leading,
                                secondarylabelModel: secondarylabelModel,
                                secondaryLabelAlignment: .leading)
    }
    
    static var getEmailField: FormInputFieldModel {
        return .init(header: .init(header: "Email Address",
                                   headerStyle: .primary),
                     body: .init(model: .init(placeholder: "Enter your email",
                                              text: "",
                                              style: .primary),
                                 style: .secondary),
                     type: .normal)
    }
    
    static var getSendLinkButton: BasicButtonModel {
        return .init(title: "Send Reset Link",
                     style: .primary)
    }
    
    static var getToast: BasicToastModel {
        return .init(icon: Tokens.Icons.Objects.circles.checkmark,
                     text: "Reset link sent, check your email.",
                     fontColor: .white,
                     isShowing: false )
    }
}
