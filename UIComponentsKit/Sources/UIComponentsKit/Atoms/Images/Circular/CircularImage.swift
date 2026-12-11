//
//  CircularImage.swift
//  UIComponentsKit
//
//  Created by belal medhat on 25/04/2026.
//

import SwiftUI

struct CircularImage: View {
    private let model: CircularImageModel
    init(_ model: CircularImageModel) {
        self.model = model
    }
    var body: some View {
        
        AsyncImage(url: model.url) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: model.size.width, height: model.size.height)
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: model.size.width, height: model.size.width)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    .shadow(color: .gray, radius: 3)
            case .failure:
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: model.size.width, height: model.size.width)
                    .foregroundColor(.gray)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    .shadow(color: .gray, radius: 1)
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    CircularImage(.init(url: URL(string: "https://gravatar.23com/avatar/230a8a612ced284312914275ba00eb15?s=400&d=robohash&r=x")!,
                          size: CGSize(width: 50, height: 50)))
}
