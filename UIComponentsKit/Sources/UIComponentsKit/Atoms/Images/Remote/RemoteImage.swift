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
        
        AsyncImage(url: model.url) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            case .failure:
                Image(systemName: "photo.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .foregroundColor(.gray)
                    .padding(20)
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    RemoteImage(.init(url: URL(string: "https://gravatar.com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                          size: CGSize(width: 100, height: 100)))
}
