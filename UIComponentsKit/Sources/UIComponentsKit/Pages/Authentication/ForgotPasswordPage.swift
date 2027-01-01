import SwiftUI

extension Pages.Screens {
    @MainActor public static func forgotPassword(
        header: BasicHeaderModel,
        emailField: FormInputFieldModel,
        sendButton: BasicButtonModel,
        onSend: @escaping () -> Void
    ) -> some View {
        ForgotPasswordPage(
            header: header,
            emailField: emailField,
            sendButton: sendButton,
            onSend: onSend
        )
    }
}

struct ForgotPasswordPage: View {
    let header: BasicHeaderModel
    let emailField: FormInputFieldModel
    let sendButton: BasicButtonModel
    let onSend: () -> Void

    var body: some View {
        VStack() {
            Molecules.Headers.basic(header)
                .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
            VStack(spacing: Tokens.Layout.padding(.thirtyTwo)) {
                Molecules.FormInput.primary(emailField)
                Atoms.Buttons.primary(sendButton) {
                    onSend()
                }
            }.padding(.top, Tokens.Layout.padding(.thirtyTwo))
            Spacer()
        }
        .padding(Tokens.Layout.padding(.sixteen))
    }
}
