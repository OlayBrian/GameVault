//
//  APIconfig.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import Foundation

enum LLMProvider: String, CaseIterable, Identifiable {
    case faullm = "FAU LLM"
    case chatgpt = "ChatGPT"
    case gemini = "Gemini"

    var id: String { rawValue }

    var model: String {
        switch self {
        case .faullm:
            return "gemma4-vibe"
        case .chatgpt:
            return "gpt-5.6-luna"
        case .gemini:
            return "gemini-3.8-flash"
        }
    }

    var keyName: String {
        switch self {
        case .faullm:
            return "FAULLM_API_KEY"
        case .chatgpt:
            return "CHATGPT_API_KEY"
        case .gemini:
            return "GEMINI_API_KEY"
        }
    }
}

enum APIConfig {
    static let baseURL = "https://api.rawg.io/api"

    static let trussedURL =
        "https://trussed.eng.fau.edu/provider/generic/chat/completions"

    static var apiKey: String? {
        loadSecret("RAWG_API_KEY")
    }

    static func llmAPIKey(for provider: LLMProvider) -> String? {
        loadSecret(provider.keyName)
    }

    private static func loadSecret(_ key: String) -> String? {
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

        return dictionary[key] as? String
    }
}
