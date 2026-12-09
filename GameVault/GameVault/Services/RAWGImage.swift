//
//  RAWGImage.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/8/26.
//


import Foundation

enum RAWGImage {
    static func resizedURL(
        _ url: URL,
        width: Int
    ) -> URL {
        guard var components = URLComponents(
            url: url,
            resolvingAgainstBaseURL: false
        ),
        components.host == "media.rawg.io",
        components.path.hasPrefix("/media/games/")
        else {
            return url
        }

        components.path = components.path.replacingOccurrences(
            of: "/media/games/",
            with: "/media/resize/\(width)/-/games/"
        )

        return components.url ?? url
    }
}
