//
//  RemoteImage.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/05/2026.
//

import Foundation
import SwiftUI

struct RemoteImage: View {
    private let model: RemoteImageModel
    init(_ model: RemoteImageModel) {
        self.model = model
    }
    var body: some View {
        Group {
            if let url = model.url {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .empty:
                        ProgressView()
                        
                    default:
                        model.placeholder
                            .resizable()
                            .scaledToFit()
                            .padding(20)
                    }
                }
            } else {
                model.placeholder
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    RemoteImage(.init(url: URL(string: "https://gr12avatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                      size: CGSize(width: 100, height: 100),
                      placeholder: Image(systemName: "leaf")))
}
