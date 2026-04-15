//
//  BasicToast.swift
//  UIComponentsKit
//
//  Created by belal medhat on 10/03/2026.
//

import SwiftUI

struct BasicToast: View {
    @Bindable private var model: BasicToastModel

    init(_ model: BasicToastModel) {
        self.model = model
    }

    var body: some View {
        if model.isShowing {
            HStack(spacing: Tokens.Layout.size(.twelve)) {

                Image(model.type.icon)
                    .resizable()
                    .frame(
                        width: Tokens.Layout.size(.twentyFour),
                        height: Tokens.Layout.size(.twentyFour)
                    )
                    .foregroundStyle(model.type.iconColor)

                Text(model.text)
                    .font(.setCustom(.InterRegular,
                                     size: Tokens.Layout.size(.sixteen)))
                    .foregroundStyle(model.type.fontColor)
            }
            .padding(Tokens.Layout.size(.twelve))
            .background(Tokens.Colors.Backgrounds.darkGray)
            .cornerRadius(Tokens.Layout.radius(.eight), corners: .allCorners)
            .shadow(radius: 1, y: 3)
            .transition(.move(edge: .bottom).combined(with: .opacity))
            .onAppear {
                triggerHaptic()

                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation {
                        model.isShowing = false
                    }
                }
            }
        }
    }

    private func triggerHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(model.type.haptic)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    BasicToast(.init(text: "Reset link sent, check your email.",
                     type: .success))
    
}


