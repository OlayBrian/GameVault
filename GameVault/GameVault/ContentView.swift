//
//  ContentView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/3/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DiscoverView()
                .tabItem {
                    Label("Discover", systemImage: "safari")
                }

            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            MyVaultView()
                .tabItem {
                    Label("My Vault", systemImage: "gamecontroller")
                }
        }
        .tint(.purple)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
