//
//  GameViewSummary.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct GameSummaryView: View {
    let game: Game

    @State private var summary: String?
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var requestCount = 0
    @State private var selectedProvider: LLMProvider = .faullm

    private let service = TrussedService()

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {

            Label("AI Game Summary", systemImage: "sparkles")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.purple)
            
            Picker("AI Provider", selection: $selectedProvider) {
                ForEach(LLMProvider.allCases) { provider in
                    Text(provider.rawValue)
                        .tag(provider)
                }
            }
            .pickerStyle(.segmented)
            .disabled(isLoading)
            .onChange(of: selectedProvider) {
                summary = nil
                errorMessage = nil
            }

            if isLoading {
                ProgressView("Generating summary...")
                    .frame(maxWidth: .infinity)
                    .padding()

            } else if let summary {
                Text(summary)
                    .lineSpacing(5)

                Text("AI-generated using \(selectedProvider.rawValue)")
                    .font(.caption)
                    .foregroundStyle(.secondary)

            } else {
                Text("Get a quick overview of this game's gameplay and key features.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }

            if !isLoading {
                Button {
                    requestCount += 1
                } label: {
                    Label(
                        summary == nil
                            ? "Generate Summary"
                            : "Regenerate Summary",
                        systemImage: "sparkles"
                    )
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .background(Color.purple.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
                .foregroundStyle(.purple)
                .disabled(game.descriptionRaw?.isEmpty ?? true)
            }
        }
        .padding()
        .background(Color.purple.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.purple.opacity(0.3))
        }
        .task(id: requestCount) {
            guard requestCount > 0 else { return }
            await generateSummary()
        }
    }

    @MainActor
    private func generateSummary() async {
        guard let description = game.descriptionRaw else {
            return
        }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let result = try await service.summarizeGame(
                name: game.name,
                description: description,
                provider: selectedProvider
            )

            guard !Task.isCancelled else { return }

            summary = result
        } catch {
            guard !Task.isCancelled else { return }

            errorMessage = error.localizedDescription
        }
    }
}
