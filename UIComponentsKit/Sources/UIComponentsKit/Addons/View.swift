//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/12/2025.
//

import SwiftUI
extension View {
    public func cornerRadius(
        _ radius: CGFloat,
        corners: UIRectCorner
    ) -> some View {
        clipShape(
            RoundedCorner(radius: radius, corners: corners)
        )
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        Path(
            UIBezierPath(
                roundedRect: rect,
                byRoundingCorners: corners,
                cornerRadii: CGSize(width: radius, height: radius)
            ).cgPath
        )
    }
}
extension View {
    @ViewBuilder
    func splitIntoMultiLine(
        _ isOn: Bool,
        alignment: TextAlignment = .center
    ) -> some View {
        if isOn {
            self.modifier(MultiLine(alignment: alignment))
        } else {
            self
        }
    }
}

struct MultiLine: ViewModifier {
    let alignment: TextAlignment
    func body(content: Content) -> some View {
        content
            .multilineTextAlignment(alignment)
    }
}

struct ToastModifier: ViewModifier {
    @Bindable var model: BasicToastModel

    func body(content: Content) -> some View {
        ZStack {
            content
            VStack {
                Spacer()
                BasicToast(model)
                    .padding(.bottom, 40)
            }
        }
    }
}
extension View {
    public func toast(_ model: BasicToastModel) -> some View {
        modifier(ToastModifier(model: model))
    }
}

extension View {
    public func loader(_ isLoading: Bool) -> some View {
        self.modifier(LoaderModifier(isLoading: isLoading))
    }
}
