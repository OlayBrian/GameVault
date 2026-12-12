//
//  SplashView.swift.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/11/26.
//

import SwiftUI

struct SplashView: View {

    var body: some View {
        ZStack {
            Color(red: 0.06, green: 0.08, blue: 0.12)
                .ignoresSafeArea()

            VStack(spacing: 16) {

                Spacer()

                Image("GameVaultLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 32))
                    .shadow(
                        color: .purple.opacity(0.4),
                        radius: 25
                    )

                Text("GameVault")
                    .font(.system(size: 42, weight: .bold))
                    .foregroundStyle(.white)

                Text("Discover. Collect. Play.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Spacer()

                ProgressView()
                    .tint(.purple)
                    .padding(.bottom, 24)

                Text("Developed by Brian Ribeiro")
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .padding(.bottom, 40)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    SplashView()
}
