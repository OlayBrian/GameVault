//
//  CachedAsyncImage.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/8/26.
//


import SwiftUI
import UIKit

struct CachedAsyncImage<Content: View, Placeholder: View>: View {

    let url: URL?

    private let content: (Image) -> Content
    private let placeholder: () -> Placeholder

    @State private var loadedImage: UIImage?
    @State private var loadedURL: URL?

    init(
        url: URL?,
        @ViewBuilder content: @escaping (Image) -> Content,
        @ViewBuilder placeholder: @escaping () -> Placeholder
    ) {
        self.url = url
        self.content = content
        self.placeholder = placeholder
    }

    var body: some View {
        Group {
            if let loadedImage, loadedURL == url {
                content(Image(uiImage: loadedImage))
            } else {
                placeholder()
            }
        }
        .task(id: url) {
            await loadImage()
        }
    }

    @MainActor
    private func loadImage() async {
        guard !Task.isCancelled else { return }

        loadedImage = nil
        loadedURL = nil

        guard let url else { return }

        if let cachedImage = ImageCache.shared.get(for: url) {
            loadedImage = cachedImage
            loadedURL = url
            return
        }

        do {
            let (data, response) =
                try await URLSession.shared.data(from: url)

            guard let response = response as? HTTPURLResponse,
                  (200...299).contains(response.statusCode),
                  let image = UIImage(data: data),
                  !Task.isCancelled else {
                return
            }

            ImageCache.shared.set(image, for: url)

            loadedImage = image
            loadedURL = url

        } catch {
            // Keep displaying the placeholder if loading fails.
        }
    }
}