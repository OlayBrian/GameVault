//
//  MyVaultView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/7/26.
//

import SwiftUI

struct MyVaultView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Your Vault is Empty",
                systemImage: "gamecontroller",
                description: Text("Add games to your personal library.")
            )
            .navigationTitle("My Vault")
        }
    }
}

#Preview {
    MyVaultView()
}
