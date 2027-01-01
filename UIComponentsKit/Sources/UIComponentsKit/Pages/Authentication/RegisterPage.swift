import SwiftUI

struct RegisterPage: View {
    let header: BasicHeaderModel
    let segments: SegmentControlModel<RegisterSegmentTypes>
    let signIn: SigninFormModel
    let signUp: SignupFormModel
    let onSignIn: () -> Void
    let onSignUp: () -> Void

    var body: some View {
        VStack {
            Molecules.Headers.basic(header)
                .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
            Molecules.SegmentControls.primary(segments)
                .padding(.bottom, Tokens.Layout.padding(.thirtyTwo))
            switch segments.selected {
            case .signIn:
                Organisms.Forms.signIn(signIn, onTapSignIn: onSignIn)
            case .signUp:
                Organisms.Forms.signUp(signUp, onTapSignUp: onSignUp)
            }
        }
        .padding(Tokens.Layout.padding(.sixteen))
    }
}
