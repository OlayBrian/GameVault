//
//  MyVaultView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

import SwiftUI
import SwiftData

struct MyVaultView: View {
    @Environment(\.modelContext) private var modelContext

    @Query(sort: \SavedGame.dateAdded, order: .reverse)
    private var savedGames: [SavedGame]

    @State private var showLibraryError = false
    @State private var libraryError = ""

    var body: some View {
        NavigationStack {
            Group {
                if savedGames.isEmpty {
                    ContentUnavailableView(
                        "Your Vault is Empty",
                        systemImage: "gamecontroller",
                        description: Text(
                            "Discover and save games to build your personal library."
                        )
                    )
                } else {
                    List {
                        Section {
                            ForEach(savedGames, id: \.gameId) { game in
                                gameRow(game)
                                    .listRowBackground(
                                        Color.white.opacity(0.04)
                                    )
                            }
                            .onDelete(perform: deleteGames)
                        } header: {
                            Text("\(savedGames.count) Saved Games")
                        }
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                }
            }
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            .background(
                Color(red: 0.06, green: 0.08, blue: 0.12)
            )
            .navigationTitle("My Vault")
            .alert("Library Error", isPresented: $showLibraryError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(libraryError)
            }
        }
    }

    private func gameRow(_ game: SavedGame) -> some View {
        HStack(spacing: 14) {
            AsyncImage(
                url: URL(string: game.backgroundImage ?? "")
            ) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ZStack {
                    Color.gray.opacity(0.2)

                    Image(systemName: "gamecontroller")
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 90, height: 70)
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 6) {
                Text(game.name)
                    .font(.headline)

                Text(game.status)
                    .font(.subheadline)
                    .foregroundStyle(.purple)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }

    private func deleteGames(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(savedGames[index])
        }

        do {
            try modelContext.save()
        } catch {
            modelContext.rollback()
            libraryError = error.localizedDescription
            showLibraryError = true
        }
    }
}

#Preview {
    MyVaultView()
        .modelContainer(for: SavedGame.self, inMemory: true)
}
