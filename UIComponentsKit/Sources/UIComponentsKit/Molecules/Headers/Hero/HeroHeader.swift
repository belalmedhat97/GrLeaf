//
//  SwiftUIView.swift
//  UIComponentsKit
//
//  Created by belal medhat on 15/07/2026.
//

import SwiftUI


struct HeroBadge: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .bold))
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(Color.white.opacity(0.22))
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
            )
    }
}

struct GlassIconButton: View {
    let iconName: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: iconName)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Color.white.opacity(0.22))
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                )
        }
    }
}
// MARK: - 4. ORGANISMS
struct HeroHeader: View {
    let model: HeroHeaderModel
    init(_ model: HeroHeaderModel) {
        self.model = model
    }
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RemoteImage(.init(url: model.imageURL,
                              placeholder: model.placeholder))
            .frame(height: 360)
            .clipped()
//            AsyncImage(url: URL(string: "https://storage.googleapis.com/banani-generated-images/generated-images/2df8a47b-8684-4f45-86e3-60f7980e4c2f.jpg")) { phase in
//                switch phase {
//                case .success(let image):
//                    image.resizable()
//                        .aspectRatio(contentMode: .fill)
//                default:
//                    Color.gray
//                }
//            }
//            .frame(height: 360)
//            .clipped()
//            
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.black.opacity(0.28),
                    Color.clear,
                    Color.black.opacity(0.55)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            
            VStack {
                HStack {
                    Spacer()
                    HStack(spacing: 10) {
                        GlassIconButton(iconName: "square.and.arrow.up", action: {})
                        GlassIconButton(iconName: "heart", action: {})
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 50)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(model.title)
                    .font(.system(size: 26, weight: .heavy))
                    .foregroundColor(.white)
                
                Text(model.scientificName)
                    .font(.system(size: 14).italic())
                    .foregroundColor(.white.opacity(0.8))
                
                Text(model.description)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.65))
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
        .frame(height: 360)
    }
}

// MARK: - PREVIEW PROVIDER
struct HeroHeader_Previews: PreviewProvider {
    static var previews: some View {
        HeroHeader(HeroHeaderModel(
            imageURL: URL(string: "https://storage.googleapis.com/banani-generated-images/generated-images/2df8a47b-8684-4f45-86e3-60f7980e4c2f.jpg"),
            placeholder: .init(.leafGreen),
            title: "Monstera Deliciosa",
            scientificName: "Monstera deliciosa Liebm.",
            description: "Described by F.M. Liebmann, 1849"
        ))
    }
}
