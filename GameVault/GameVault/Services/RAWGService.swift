//
//  RAWGService.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation

enum RAWGError: LocalizedError {
    case missingAPIKey
    case invalidURL
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .missingAPIKey:
            return "RAWG API key is missing."
        case .invalidURL:
            return "Invalid API URL."
        case .invalidResponse:
            return "Invalid response from RAWG."
        }
    }
}

struct RAWGService {

    func fetchGames(ordering: String = "-added") async throws -> [Game] {

        guard let apiKey = APIConfig.apiKey,
              !apiKey.isEmpty else {
            throw RAWGError.missingAPIKey
        }

        var components = URLComponents(
            string: "\(APIConfig.baseURL)/games"
        )

        components?.queryItems = [
            URLQueryItem(name: "key", value: apiKey),
            URLQueryItem(name: "ordering", value: ordering),
            URLQueryItem(name: "page_size", value: "20")
        ]

        guard let url = components?.url else {
            throw RAWGError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw RAWGError.invalidResponse
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        let gameResponse = try decoder.decode(
            GameResponse.self,
            from: data
        )

        return gameResponse.results
    }
}
