//
//  DiscoverView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct DiscoverView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Find your next favorite game.")
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .navigationTitle("Discover")
        }
    }
}

#Preview {
    DiscoverView()
}
