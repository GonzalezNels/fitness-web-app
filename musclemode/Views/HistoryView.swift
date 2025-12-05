//
//  HistoryView.swift
//  musclemode
//
//  Workout history list view
//

import SwiftUI

struct HistoryView: View {
    @StateObject private var historyViewModel = HistoryViewModel()
    let userId: String
    
    var body: some View {
        Group {
            if historyViewModel.isLoading {
                ProgressView("Loading history...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if historyViewModel.workouts.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "clock.arrow.circlepath")
                        .font(.system(size: 60))
                        .foregroundColor(.secondary)
                    Text("No workout history yet")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    Text("Complete a workout to see it here")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(historyViewModel.workouts) { workout in
                        WorkoutHistoryRow(workout: workout)
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Workout History")
        .navigationBarTitleDisplayMode(.large)
        .task {
            await historyViewModel.loadWorkouts(for: userId)
        }
        .onAppear {
            // Refresh when view appears (e.g., when switching tabs)
            Task {
                await historyViewModel.loadWorkouts(for: userId)
            }
        }
        .refreshable {
            await historyViewModel.loadWorkouts(for: userId)
        }
    }
}

struct WorkoutHistoryRow: View {
    let workout: Workout
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(dateFormatter.string(from: workout.date))
                    .font(.headline)
                Spacer()
                if workout.isComplete {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                }
            }
            
            Text("\(workout.mode.displayName) · \(workout.focus.displayName)")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            HStack {
                Text("\(workout.totalExercises) exercises")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                if workout.totalExercises > 0 {
                    Text("•")
                        .foregroundColor(.secondary)
                    Text("\(workout.completedCount)/\(workout.totalExercises) completed")
                        .font(.caption)
                        .foregroundColor(workout.isComplete ? .green : .secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        HistoryView(userId: "test-user-id")
    }
}

