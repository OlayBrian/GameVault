//
//  LoginView.swift
//  GameVault
//
//  Created by Brian Ribeiro on 12/10/26.
//


import SwiftUI

struct LoginView: View {

    @EnvironmentObject var authService: AuthService

    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isSigningUp = false
    @State private var isSubmitting = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                // GameVault branding
                Image(systemName: "gamecontroller.fill")
                    .font(.system(size: 70))
                    .foregroundStyle(.purple)

                Text("GameVault")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(isSigningUp ? "Create your account" : "Welcome back")
                    .foregroundStyle(.secondary)

                // Authentication fields
                VStack(spacing: 16) {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textContentType(.emailAddress)
                        .padding()
                        .background(.gray.opacity(0.15))
                        .cornerRadius(12)

                    SecureField("Password", text: $password)
                        .textContentType(
                            isSigningUp ? .newPassword : .password
                        )
                        .padding()
                        .background(.gray.opacity(0.15))
                        .cornerRadius(12)

                    if isSigningUp {
                        SecureField("Confirm Password", text: $confirmPassword)
                            .textContentType(.newPassword)
                            .padding()
                            .background(.gray.opacity(0.15))
                            .cornerRadius(12)
                    }
                }

                // Authentication errors
                if !authService.errorMessage.isEmpty {
                    Text(authService.errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }

                // Login or signup button
                Button {
                    authenticate()
                } label: {
                    Group {
                        if isSubmitting {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text(isSigningUp ? "Sign Up" : "Log In")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundStyle(.white)
                    .background(.purple)
                    .cornerRadius(12)
                }
                .disabled(
                    email.isEmpty ||
                    password.isEmpty ||
                    isSubmitting
                )

                // Switch between login and signup
                Button {
                    isSigningUp.toggle()
                    authService.errorMessage = ""
                    password = ""
                    confirmPassword = ""
                } label: {
                    Text(
                        isSigningUp
                        ? "Already have an account? Log In"
                        : "Don't have an account? Sign Up"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.purple)
                }
                .disabled(isSubmitting)
            }
            .padding(24)
            .padding(.top, 60)
        }
        .preferredColorScheme(.dark)
    }

    private func authenticate() {
        if isSigningUp && password != confirmPassword {
            authService.errorMessage = "Passwords do not match."
            return
        }

        isSubmitting = true

        let normalizedEmail = email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        Task {
            defer { isSubmitting = false }

            if isSigningUp {
                await authService.signUp(
                    email: normalizedEmail,
                    password: password
                )
            } else {
                await authService.login(
                    email: normalizedEmail,
                    password: password
                )
            }
        }
    }
}
