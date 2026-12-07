//
//  APIconfig.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation

enum APIConfig {
    static let baseURL = "https://api.rawg.io/api"

    static var apiKey: String? {
        guard let url = Bundle.main.url(
            forResource: "Secrets",
            withExtension: "plist"
        ),
        let data = try? Data(contentsOf: url),
        let dictionary = try? PropertyListSerialization.propertyList(
            from: data,
            options: [],
            format: nil
        ) as? [String: Any] else {
            return nil
        }

        return dictionary["RAWG_API_KEY"] as? String
    }
}

