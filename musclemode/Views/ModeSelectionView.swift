//
//  ModeSelectionView.swift
//  musclemode
//
//  Screen for selecting equipment mode
//

import SwiftUI

struct ModeSelectionView: View {
    @ObservedObject var workoutViewModel: WorkoutViewModel
    @Binding var selectedMode: EquipmentMode?
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Where are you working out today?")
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.top, 40)
            
            VStack(spacing: 16) {
                ForEach(EquipmentMode.allCases, id: \.self) { mode in
                    Button(action: {
                        selectedMode = mode
                        workoutViewModel.selectedMode = mode
                    }) {
                        HStack {
                            Image(systemName: iconForMode(mode))
                                .font(.title2)
                                .frame(width: 40)
                            
                            Text(mode.displayName)
                                .font(.headline)
                            
                            Spacer()
                            
                            if selectedMode == mode {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                            }
                        }
                        .padding()
                        .background(selectedMode == mode ? Color.blue.opacity(0.1) : Color(.systemGray6))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(selectedMode == mode ? Color.blue : Color.clear, lineWidth: 2)
                        )
                    }
                    .foregroundColor(.primary)
                }
            }
            .padding(.horizontal, 24)
            
            Spacer()
        }
        .navigationTitle("Select Mode")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func iconForMode(_ mode: EquipmentMode) -> String {
        switch mode {
        case .gym:
            return "dumbbell.fill"
        case .home:
            return "house.fill"
        case .noEquipment:
            return "figure.walk"
        }
    }
}

#Preview {
    NavigationStack {
        ModeSelectionView(
            workoutViewModel: WorkoutViewModel(),
            selectedMode: .constant(.home)
        )
    }
}

