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
    let upgradeQuality: Bool

    private let content: (Image) -> Content
    private let placeholder: () -> Placeholder

    @State private var loadedImage: UIImage?
    @State private var loadedURL: URL?

    init(
        url: URL?,
        upgradeQuality: Bool = false,
        @ViewBuilder content: @escaping (Image) -> Content,
        @ViewBuilder placeholder: @escaping () -> Placeholder
    ) {
        self.url = url
        self.upgradeQuality = upgradeQuality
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

        let lowQualityURL = RAWGImage.resizedURL(
            url,
            width: 420
        )

        let highQualityURL = RAWGImage.resizedURL(
            url,
            width: 1280
        )

        // Reuse a high-quality image if already cached.
        if let cachedImage = ImageCache.shared.get(
            for: highQualityURL
        ) {
            loadedImage = cachedImage
            loadedURL = url
            return
        }

        // Reuse the original if it was previously downloaded.
        if let cachedImage = ImageCache.shared.get(for: url) {
            loadedImage = cachedImage
            loadedURL = url
            return
        }

        // Load the smaller image first.
        var preview = await fetchImage(
            from: lowQualityURL
        )

        guard !Task.isCancelled else { return }

        // Fall back to the original if resizing fails.
        if preview == nil && lowQualityURL != url {
            preview = await fetchImage(from: url)

            guard !Task.isCancelled else { return }

            if let preview {
                loadedImage = preview
                loadedURL = url
                return
            }
        }

        if let preview {
            loadedImage = preview
            loadedURL = url
        }

        // Small thumbnails do not need quality upgrades.
        guard upgradeQuality,
              lowQualityURL != highQualityURL,
              !Task.isCancelled else {
            return
        }

        // Upgrade only when network conditions permit.
        if let highQualityImage = await fetchImage(
            from: highQualityURL,
            restrictedDownload: true
        ) {
            guard !Task.isCancelled else { return }

            withAnimation(.easeInOut(duration: 0.25)) {
                loadedImage = highQualityImage
                loadedURL = url
            }
        }
    }

    @MainActor
    private func fetchImage(
        from url: URL,
        restrictedDownload: Bool = false
    ) async -> UIImage? {

        guard !Task.isCancelled else { return nil }

        if let cachedImage = ImageCache.shared.get(for: url) {
            return cachedImage
        }

        var request = URLRequest(url: url)

        if restrictedDownload {
            request.allowsExpensiveNetworkAccess = false
            request.allowsConstrainedNetworkAccess = false
        }

        do {
            let (data, response) =
                try await URLSession.shared.data(for: request)

            guard let response = response as? HTTPURLResponse,
                  (200...299).contains(response.statusCode),
                  let image = UIImage(data: data),
                  !Task.isCancelled else {
                return nil
            }

            ImageCache.shared.set(image, for: url)

            return image

        } catch {
            return nil
        }
    }
}
