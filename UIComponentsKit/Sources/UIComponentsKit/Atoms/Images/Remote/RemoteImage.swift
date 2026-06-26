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

struct RemoteCachedImage<Content: View, Placeholder: View>: View {
    let url: URL?
    let content: (Image) -> Content
    let placeholder: () -> Placeholder
    
    // StateObject ensures this loader survives shifting grid states
    @StateObject private var viewModel: GridImageViewModel
    
    init(
        url: URL?,
        @ViewBuilder content: @escaping (Image) -> Content,
        @ViewBuilder placeholder: @escaping () -> Placeholder
    ) {
        self.url = url
        self.content = content
        self.placeholder = placeholder
        self._viewModel = StateObject(wrappedValue: GridImageViewModel(url: url))
    }
    
    var body: some View {
        Group {
            if url == nil {
                placeholder()
            } else {
                if let uiImage = viewModel.image {
                    content(Image(uiImage: uiImage))
                } else {
                    ProgressView()
                }
            }
        }
        .task {
            await viewModel.loadImage()
        }
    }
}



@MainActor
class GridImageViewModel: ObservableObject {
    @Published var image: UIImage?
    @Published var isLoading = false
    
    let url: URL?
    private var downloadTask: Task<Void, Never>?
    
    init(url: URL?) {
        self.url = url
    }
    
    func loadImage() async {
        // 1. Check Cache first
        guard let url else { return }
        if let cached = await ImageCache.shared.load(for: url) {
            self.image = cached
            return
        }
        
        guard !isLoading else { return }
        isLoading = true
        
        // 2. Download once and save
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let downloadedImage = UIImage(data: data) {
                await ImageCache.shared.save(downloadedImage, for: url)
                self.image = downloadedImage
            }
        } catch {
            print("Error downloading image: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
    
    func cancelLoading() {
        // Optional: If you want to cancel when scrolled deeply away,
        // but keeping it running allows off-screen images to finish loading into cache!
    }
}
