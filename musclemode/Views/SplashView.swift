//
//  SplashView.swift
//  musclemode
//
//  Splash/Intro screen with student info
//

import SwiftUI

struct SplashView: View {
    // TODO: Replace with your actual name and Z-number
    private let studentName = "Nelson Gonzalez"
    private let zNumber = "Z23746097"
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("MuscleMode Lite")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(spacing: 8) {
                Text("Student: \(studentName)")
                    .font(.headline)
                Text("Z#: \(zNumber)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 20)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    SplashView()
}

