//
//  WorkoutSetupView.swift
//  musclemode
//
//  Screen for selecting workout focus and generating workout
//

import SwiftUI

struct WorkoutSetupView: View {
    @ObservedObject var workoutViewModel: WorkoutViewModel
    @State private var selectedFocus: WorkoutFocus?
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 24) {
            Text("What's your focus today?")
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.top, 40)
            
            VStack(spacing: 16) {
                ForEach(WorkoutFocus.allCases, id: \.self) { focus in
                    Button(action: {
                        selectedFocus = focus
                        workoutViewModel.selectedFocus = focus
                    }) {
                        HStack {
                            Image(systemName: iconForFocus(focus))
                                .font(.title2)
                                .frame(width: 40)
                            
                            Text(focus.displayName)
                                .font(.headline)
                            
                            Spacer()
                            
                            if selectedFocus == focus {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding()
                        .background(selectedFocus == focus ? Color.blue.opacity(0.1) : Color(.systemGray6))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(selectedFocus == focus ? Color.blue : Color.clear, lineWidth: 2)
                        )
                    }
                    .foregroundColor(.primary)
                }
            }
            .padding(.horizontal, 24)
            
            Spacer()
            
            Button(action: {
                Task {
                    await workoutViewModel.generateWorkout()
                    if workoutViewModel.currentWorkout != nil {
                        dismiss()
                    }
                }
            }) {
                HStack {
                    if workoutViewModel.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    }
                    Text("Generate Workout")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(canGenerateWorkout ? Color.blue : Color.gray)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .disabled(!canGenerateWorkout || workoutViewModel.isLoading)
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .navigationTitle("Workout Setup")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: .constant(workoutViewModel.errorMessage != nil)) {
            Button("OK") {
                workoutViewModel.errorMessage = nil
            }
        } message: {
            Text(workoutViewModel.errorMessage ?? "")
        }
        .onChange(of: workoutViewModel.currentWorkout) { _, newValue in
            if newValue != nil {
                dismiss()
            }
        }
    }
    
    private var canGenerateWorkout: Bool {
        workoutViewModel.selectedMode != nil && selectedFocus != nil
    }
    
    private func iconForFocus(_ focus: WorkoutFocus) -> String {
        switch focus {
        case .fullBody:
            return "figure.stand"
        case .upper:
            return "figure.arms.open"
        case .lower:
            return "figure.walk"
        case .push:
            return "arrow.up.circle.fill"
        case .pull:
            return "arrow.down.circle.fill"
        case .legs:
            return "figure.run"
        }
    }
}

#Preview {
    NavigationStack {
        WorkoutSetupView(workoutViewModel: WorkoutViewModel())
    }
}

