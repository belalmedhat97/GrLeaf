import SwiftUI

extension Pages.Screens {
    @MainActor public static func emailVerification(
        header: BasicHeaderModel,
        email: String,
        info: InfoListModel,
        openEmailButton: BasicButtonModel,
        resendButton: BasicButtonModel,
        openEmailApp: @escaping () -> Void,
        resendVerification: @escaping () -> Void
    ) -> some View {
        EmailVerificationPage(
            header: header,
            email: email,
            info: info,
            openEmailButton: openEmailButton,
            resendButton: resendButton,
            openEmailApp: openEmailApp,
            resendVerification: resendVerification
        )
    }
}

struct EmailVerificationPage: View {
    let header: BasicHeaderModel
    let email: String
    let info: InfoListModel
    let openEmailButton: BasicButtonModel
    let resendButton: BasicButtonModel
    let openEmailApp: () -> Void
    let resendVerification: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: Tokens.Layout.size(.twentyFour)) {
                Molecules.Headers.basic(header)
                Atoms.Labels.primary(.init(text: email, style: .body))
                    .padding()
                    .background(Tokens.Colors.Backgrounds.lightGreen).clipShape(Capsule())
                Molecules.Lists.info(info)
                    .padding()
                    .background(RoundedRectangle(cornerRadius: Tokens.Layout.radius(.sixteen))
                        .stroke(Color(Tokens.Colors.Borders.lightGray), lineWidth: 1))
                VStack(spacing: Tokens.Layout.size(.twelve)) {
                    Atoms.Buttons.primary(openEmailButton) {
                        openEmailApp()
                    }
                    Atoms.Buttons.primary(resendButton) {
                        resendVerification()
                    }
                }
                .padding(.bottom)
            }
            .padding(.all, Tokens.Layout.size(.twentyFour))
        }
    }
}
