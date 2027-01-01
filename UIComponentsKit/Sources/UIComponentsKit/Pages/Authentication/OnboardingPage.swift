import SwiftUI

extension Pages.Screens {
    @MainActor public static func onboarding(
        image: BasicImageModel,
        badge: RoundedImageModel,
        title: BasicLabelModel,
        subtitle: BasicLabelModel,
        button: BasicButtonModel,
        onContinue: @escaping () -> Void
    ) -> some View {
        OnboardingPage(
            image: image,
            badge: badge,
            title: title,
            subtitle: subtitle,
            button: button,
            onContinue: onContinue
        )
    }
}

struct OnboardingPage: View {
    let image: BasicImageModel
    let badge: RoundedImageModel
    let title: BasicLabelModel
    let subtitle: BasicLabelModel
    let button: BasicButtonModel
    let onContinue: () -> Void

    var body: some View {
        GeometryReader { content in
            ZStack {
                VStack {
                    ZStack {
                        Atoms.Images.primary(image)
                            .frame(width: content.size.width, height: content.size.height/2)
                            .background(Tokens.Colors.Backgrounds.lightPink)
                            .cornerRadius(Tokens.Layout.radius(.twenty) * 2, corners: [.bottomLeft, .bottomRight])
                            .shadow(radius: 5, y: 1)
                    }
                    VStack() {
                        Atoms.Labels.primary(title)
                        Spacer(minLength: Tokens.Layout.size(.twentyFour) + 2)
                        Atoms.Labels.primary(subtitle)
                        Spacer(minLength: Tokens.Layout.size(.sixtyFour) - 4)
                        Atoms.Buttons.primary(button) {
                            onContinue()
                        }
                    }.padding(EdgeInsets(top: Tokens.Layout.size(.sixtyFour),
                                         leading: Tokens.Layout.size(.thirtyTwo),
                                         bottom: Tokens.Layout.size(.eighty),
                                         trailing: Tokens.Layout.size(.thirtyTwo)))
                }
                Atoms.Images.rounded(badge)
            }.frame(width: content.size.width,
                    height: content.size.height,
                    alignment: .top)
        }
        .ignoresSafeArea()
    }
}
