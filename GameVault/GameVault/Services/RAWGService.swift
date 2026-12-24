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

    func fetchGames(
        ordering: String? = "-added",
        dates: String? = nil,
        search: String? = nil
    ) async throws -> [Game] {
        

        guard let apiKey = APIConfig.apiKey,
              !apiKey.isEmpty else {
            throw RAWGError.missingAPIKey
        }

        var components = URLComponents(
            string: "\(APIConfig.baseURL)/games"
        )

        components?.queryItems = [
            URLQueryItem(name: "key", value: apiKey),
            URLQueryItem(name: "page_size", value: "20")
        ]

        if let ordering = ordering {
            components?.queryItems?.append(
                URLQueryItem(name: "ordering", value: ordering)
            )
        }

        if let search = search {
            components?.queryItems?.append(
                URLQueryItem(name: "search", value: search)
            )
        }
        
        if let dates = dates {
            components?.queryItems?.append(
                URLQueryItem(name: "dates", value: dates)
            )
        }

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
    func fetchRecentlyReleasedGames() async throws -> [Game] {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")

        let today = Date()

        let startDate = Calendar.current.date(
            byAdding: .day,
            value: -90,
            to: today
        ) ?? today

        let dateRange = "\(formatter.string(from: startDate)),\(formatter.string(from: today))"

        return try await fetchGames(
            ordering: "-added",
            dates: dateRange
        )
    }
    func searchGames(query: String) async throws -> [Game] {
        return try await fetchGames(
            ordering: nil,
            search: query
        )
    }
    func fetchGameDetails(id: Int) async throws -> Game {
        guard let apiKey = APIConfig.apiKey,
              !apiKey.isEmpty else {
            throw RAWGError.missingAPIKey
        }

        var components = URLComponents(
            string: "\(APIConfig.baseURL)/games/\(id)"
        )

        components?.queryItems = [
            URLQueryItem(name: "key", value: apiKey)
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

        return try decoder.decode(Game.self, from: data)
    }
}
