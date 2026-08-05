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
    var model: BasicToastModel?
    init(model: BasicToastModel? = nil) {
        self.model = model
    }

    func body(content: Content) -> some View {
        ZStack {
            content
            VStack {
                Spacer()
                if let taostInfo = model {
                    BasicToast(taostInfo)
                        .padding(.bottom, 40)
                }
            }
        }
    }
}
extension View {
    public func toast(_ model: BasicToastModel?) -> some View {
        modifier(ToastModifier(model: model))
    }
}

extension View {
    public func loader(_ isLoading: Bool) -> some View {
        self.modifier(LoaderModifier(isLoading: isLoading))
    }
}

extension View {
    public func skelton(_ isLoading: Bool) -> some View {
        self.modifier(SkeltonModifier(isLoading: isLoading))
    }
}
extension String {

    var familyGradient: [Color] {

        let gradients: [[Color]] = [
            [.green, .mint],
            [.blue, .cyan],
            [.purple, .pink],
            [.orange, .yellow],
            [.teal, .green],
            [.indigo, .blue],
            [.red, .orange],
            [.brown, .orange]
        ]

        return gradients[
            abs(hashValue) % gradients.count
        ]
    }
}
