//
//  MainTabView.swift
//  musclemode
//
//  Main tab navigation for authenticated users
//

import SwiftUI

struct MainTabView: View {
    @StateObject private var workoutViewModel = WorkoutViewModel()
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Workout Flow Tab
            NavigationStack {
                WorkoutFlowView(workoutViewModel: workoutViewModel)
            }
            .tabItem {
                Label("Workout", systemImage: "figure.strengthtraining.traditional")
            }
            .tag(0)
            
            // History Tab
            if let userId = authViewModel.currentUserId {
                NavigationStack {
                    HistoryView(userId: userId)
                }
                .tabItem {
                    Label("History", systemImage: "clock.arrow.circlepath")
                }
                .tag(1)
            }
            
            // Settings Tab
            if let userId = authViewModel.currentUserId {
                NavigationStack {
                    SettingsView(authViewModel: authViewModel, userId: userId)
                }
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
            }
        }
        .onAppear {
            if let userId = authViewModel.currentUserId {
                workoutViewModel.setUserId(userId)
            }
        }
    }
}

struct WorkoutFlowView: View {
    @ObservedObject var workoutViewModel: WorkoutViewModel
    @State private var selectedMode: EquipmentMode?
    @State private var showModeSelection = false
    @State private var showWorkoutSetup = false
    
    var body: some View {
        Group {
            if workoutViewModel.currentWorkout != nil {
                TodaysWorkoutView(workoutViewModel: workoutViewModel)
            } else {
                VStack(spacing: 24) {
                    Image(systemName: "figure.strengthtraining.traditional")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("Ready to Work Out?")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Select your equipment and focus to generate a personalized workout")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Button(action: {
                        showModeSelection = true
                    }) {
                        Text("Start Workout")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 32)
                    .padding(.top, 20)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .navigationTitle("MuscleMode Lite")
                .sheet(isPresented: $showModeSelection) {
                    NavigationStack {
                        ModeSelectionView(
                            workoutViewModel: workoutViewModel,
                            selectedMode: $selectedMode
                        )
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button("Next") {
                                    if workoutViewModel.selectedMode != nil {
                                        showModeSelection = false
                                        showWorkoutSetup = true
                                    }
                                }
                                .disabled(workoutViewModel.selectedMode == nil)
                            }
                        }
                    }
                }
                .sheet(isPresented: $showWorkoutSetup) {
                    NavigationStack {
                        WorkoutSetupView(workoutViewModel: workoutViewModel)
                            .toolbar {
                                ToolbarItem(placement: .navigationBarLeading) {
                                    Button("Back") {
                                        showWorkoutSetup = false
                                        showModeSelection = true
                                    }
                                }
                            }
                    }
                }
            }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(AuthViewModel())
}

