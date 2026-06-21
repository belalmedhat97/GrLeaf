//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/04/2026.
//

import SwiftUI

struct LoaderProgress: View {
    var body: some View {
            ProgressView()
                .padding(50)
                .tint(.green)
                .foregroundStyle(.green)
                .background(Color.white)
                .cornerRadius(35)
                .controlSize(.large)
                .progressViewStyle(.circular)
                .shadow(radius: 5)
    }
}

#Preview {
    LoaderProgress()
}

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
