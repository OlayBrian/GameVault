//
//  SearchView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack {
                Text("Explore games by title.")
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .navigationTitle("Search")
            .searchable(text: $searchText, prompt: "Search games")
        }
    }
}

#Preview {
    SearchView()
}
