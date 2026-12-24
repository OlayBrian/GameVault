//
//  SearchView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @StateObject private var viewModel = SearchViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            Group {
                if searchText.trimmingCharacters(
                    in: .whitespacesAndNewlines
                ).isEmpty {
                    ContentUnavailableView(
                        "Find a Game",
                        systemImage: "magnifyingglass",
                        description: Text(
                            "Search for your favorite video games."
                        )
                    )

                } else if viewModel.isLoading {
                    ProgressView("Searching games...")

                } else if let error = viewModel.errorMessage {
                    ContentUnavailableView(
                        "Search Failed",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )

                } else if viewModel.games.isEmpty {
                    ContentUnavailableView.search(
                        text: searchText
                    )

                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Search Results")
                                .font(.title2)
                                .fontWeight(.bold)

                            Text("\(viewModel.games.count) games shown")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            LazyVGrid(
                                columns: columns,
                                spacing: 12
                            ) {
                                ForEach(viewModel.games) { game in
                                    NavigationLink {
                                        GameDetailsView(game: game)
                                    } label: {
                                        GameCard(game: game)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .background(
                Color(red: 0.06, green: 0.08, blue: 0.12)
            )
            .navigationTitle("Search")
            .searchable(
                text: $searchText,
                prompt: "Search games"
            )
            .task(id: searchText) {
                await viewModel.searchGames(query: searchText)
            }
        }
    }
}

#Preview {
    SearchView()
}
