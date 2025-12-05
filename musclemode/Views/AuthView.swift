//
//  AuthView.swift
//  musclemode
//
//  Combined login and signup view
//

import SwiftUI

struct AuthView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var isSignUpMode = false
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showError = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: "figure.strengthtraining.traditional")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    Text("MuscleMode Lite")
                        .font(.title)
                        .fontWeight(.bold)
                }
                .padding(.top, 40)
                
                // Form
                VStack(spacing: 16) {
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)
                    
                    if isSignUpMode {
                        SecureField("Confirm Password", text: $confirmPassword)
                            .textFieldStyle(.roundedBorder)
                    }
                    
                    Button(action: {
                        Task {
                            if isSignUpMode {
                                await handleSignUp()
                            } else {
                                await handleSignIn()
                            }
                        }
                    }) {
                        HStack {
                            if authViewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            }
                            Text(isSignUpMode ? "Create Account" : "Login")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(authViewModel.isLoading || email.isEmpty || password.isEmpty)
                    
                    Button(action: {
                        isSignUpMode.toggle()
                        showError = false
                    }) {
                        Text(isSignUpMode ? "Already have an account? Login" : "Don't have an account? Sign Up")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                    }
                }
                .padding(.horizontal, 32)
                
                Spacer()
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(authViewModel.errorMessage ?? "An error occurred")
            }
            .onChange(of: authViewModel.errorMessage) { _, newValue in
                if newValue != nil {
                    showError = true
                }
            }
        }
    }
    
    private func handleSignIn() async {
        guard !email.isEmpty, !password.isEmpty else {
            authViewModel.errorMessage = "Please enter email and password"
            return
        }
        
        await authViewModel.signIn(email: email, password: password)
    }
    
    private func handleSignUp() async {
        guard !email.isEmpty, !password.isEmpty else {
            authViewModel.errorMessage = "Please enter email and password"
            return
        }
        
        guard password == confirmPassword else {
            authViewModel.errorMessage = "Passwords do not match"
            return
        }
        
        guard password.count >= 6 else {
            authViewModel.errorMessage = "Password must be at least 6 characters"
            return
        }
        
        await authViewModel.signUp(email: email, password: password)
    }
}

#Preview {
    AuthView()
        .environmentObject(AuthViewModel())
}

