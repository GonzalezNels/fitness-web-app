//
//  WorkoutRepository.swift
//  musclemode
//
//  Repository for Firestore workout persistence
//

import Foundation
import FirebaseFirestore

class WorkoutRepository: ObservableObject {
    private let db = Firestore.firestore()
    private let workoutsCollection = "workouts"
    
    // Save a workout to Firestore
    func saveWorkout(_ workout: Workout) async throws {
        let workoutData: [String: Any] = [
            "userId": workout.userId,
            "date": Timestamp(date: workout.date),
            "mode": workout.mode.rawValue,
            "focus": workout.focus.rawValue,
            "exercises": workout.exercises.map { exercise in
                [
                    "id": exercise.id,
                    "exerciseId": exercise.exerciseId,
                    "name": exercise.name,
                    "muscleGroup": exercise.muscleGroup,
                    "sets": exercise.sets,
                    "reps": exercise.reps,
                    "completed": exercise.completed,
                    "equipment": exercise.equipment ?? "",
                    "description": exercise.description ?? ""
                ]
            }
        ]
        
        if let workoutId = workout.id {
            // Update existing workout
            try await db.collection(workoutsCollection).document(workoutId).setData(workoutData, merge: true)
            print("📝 Updated workout with ID: \(workoutId)")
        } else {
            // Create new workout
            let docRef = try await db.collection(workoutsCollection).addDocument(data: workoutData)
            print("✨ Created new workout with ID: \(docRef.documentID) for user: \(workout.userId)")
        }
    }
    
    // Fetch recent workouts for a user
    func fetchRecentWorkouts(for userId: String, limit: Int = 10) async throws -> [Workout] {
        print("🔍 Fetching workouts for userId: \(userId)")
        
        // Try with orderBy first, fallback to just whereField if index is missing
        let snapshot: QuerySnapshot
        do {
            snapshot = try await db.collection(workoutsCollection)
                .whereField("userId", isEqualTo: userId)
                .order(by: "date", descending: true)
                .limit(to: limit)
                .getDocuments()
        } catch {
            // If orderBy fails (likely missing index), try without it
            print("⚠️ OrderBy query failed, trying without orderBy: \(error.localizedDescription)")
            snapshot = try await db.collection(workoutsCollection)
                .whereField("userId", isEqualTo: userId)
                .limit(to: limit)
                .getDocuments()
        }
        
        print("📄 Found \(snapshot.documents.count) documents")
        
        let workouts = snapshot.documents.compactMap { doc -> Workout? in
            let data = doc.data()
            print("📋 Processing document \(doc.documentID)")
            print("   Data keys: \(data.keys)")
            
            guard let docUserId = data["userId"] as? String else {
                print("   ❌ Missing userId in document")
                return nil
            }
            guard let timestamp = data["date"] as? Timestamp else {
                print("   ❌ Missing or invalid date in document")
                return nil
            }
            guard let modeString = data["mode"] as? String,
                  let mode = EquipmentMode(rawValue: modeString) else {
                print("   ❌ Missing or invalid mode: \(data["mode"] ?? "nil")")
                return nil
            }
            guard let focusString = data["focus"] as? String,
                  let focus = WorkoutFocus(rawValue: focusString) else {
                print("   ❌ Missing or invalid focus: \(data["focus"] ?? "nil")")
                return nil
            }
            guard let exercisesData = data["exercises"] as? [[String: Any]] else {
                print("   ❌ Missing or invalid exercises data")
                return nil
            }
            
            print("   ✅ Document has valid structure")
            
            let exercises = exercisesData.compactMap { exerciseData -> WorkoutExercise? in
                guard let id = exerciseData["id"] as? String,
                      let exerciseId = exerciseData["exerciseId"] as? String,
                      let name = exerciseData["name"] as? String,
                      let muscleGroup = exerciseData["muscleGroup"] as? String,
                      let sets = exerciseData["sets"] as? Int,
                      let reps = exerciseData["reps"] as? Int,
                      let completed = exerciseData["completed"] as? Bool else {
                    return nil
                }
                
                return WorkoutExercise(
                    id: id,
                    exerciseId: exerciseId,
                    name: name,
                    muscleGroup: muscleGroup,
                    sets: sets,
                    reps: reps,
                    completed: completed,
                    equipment: exerciseData["equipment"] as? String,
                    description: exerciseData["description"] as? String
                )
            }
            
            var workout = Workout(
                userId: docUserId,
                date: timestamp.dateValue(),
                mode: mode,
                focus: focus,
                exercises: exercises
            )
            workout.id = doc.documentID
            print("   ✅ Created workout with \(exercises.count) exercises")
            return workout
        }
        
        // Sort manually if we didn't use orderBy
        let sortedWorkouts = workouts.sorted { $0.date > $1.date }
        print("✅ Successfully loaded \(sortedWorkouts.count) workouts")
        return sortedWorkouts
    }
    
    // Update workout completion status
    func updateWorkout(_ workout: Workout) async throws {
        try await saveWorkout(workout)
    }
}

