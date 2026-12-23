//
//  LoaderProgress.swift
//  UIComponentsKit
//
//  Created by belal medhat.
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
