//
//  GameCards.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//
import SwiftUI

struct GameCard: View {
    let game: Game
    var hideSensitiveImages: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            GeometryReader { geometry in
                Group {
                    if hideSensitiveImages && game.hasSensitiveContent {
                        ZStack {
                            Color.gray.opacity(0.15)

                            VStack(spacing: 8) {
                                Image(systemName: "eye.slash.fill")
                                    .font(.title2)

                                Text("Sensitive Content")
                                    .font(.caption)
                            }
                            .foregroundStyle(.secondary)
                        }
                    } else {
                        CachedAsyncImage(
                            url: URL(string: game.backgroundImage ?? "")
                        ) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ZStack {
                                Color.gray.opacity(0.2)

                                Image(systemName: "gamecontroller")
                                    .font(.largeTitle)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height
                )
                .clipped()
            }
            .frame(height: 120)

            VStack(alignment: .leading, spacing: 6) {
                Text(game.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                    .frame(
                        maxWidth: .infinity,
                        minHeight: 38,
                        alignment: .topLeading
                    )

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)

                    Text("\(game.rating, specifier: "%.1f")")

                    Spacer()

                    if let released = game.released {
                        Text(String(released.prefix(4)))
                            .foregroundStyle(.secondary)
                    }
                }
                .font(.caption)
            }
            .padding(.horizontal, 10)
            .padding(.bottom, 12)
        }
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.white.opacity(0.08))
        }
    }
}
