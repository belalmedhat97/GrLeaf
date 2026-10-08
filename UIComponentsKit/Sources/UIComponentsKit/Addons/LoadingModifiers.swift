import SwiftUI

struct LoaderModifier: ViewModifier {
    let isLoading: Bool

    func body(content: Content) -> some View {
        ZStack {
            content
                .blur(radius: isLoading ? 5 : 0)
                .disabled(isLoading)

            if isLoading {
                LoaderProgress()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isLoading)
        .allowsHitTesting(!isLoading)
    }
}

struct SkeltonModifier: ViewModifier {
    var isLoading: Bool

    func body(content: Content) -> some View {
        content
            .disabled(isLoading)
            .redacted(reason: isLoading ? .placeholder : [])
    }
}

struct ShimmerModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .overlay {
                GeometryReader { geometry in
                    LinearGradient(
                        colors: [
                            .clear,
                            .white.opacity(0.25),
                            .clear
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: geometry.size.width * 0.5)
                    .phaseAnimator([0.0, 1.0]) { shimmer, phase in
                        shimmer
                            .offset(
                                x: -geometry.size.width +
                                   (geometry.size.width * 2 * phase)
                            )
                    } animation: { _ in
                        .linear(duration: 1.4)
                    }
                }
                .mask(content)
            }
    }
}

extension View {
    func shimmering() -> some View {
        modifier(ShimmerModifier())
    }
}
