//
//  Workout.swift
//  musclemode
//
//  Workout model for Firestore persistence
//

import Foundation
import FirebaseFirestore

struct Workout: Identifiable, Equatable {
    var id: String?
    let userId: String
    let date: Date
    let mode: EquipmentMode
    let focus: WorkoutFocus
    var exercises: [WorkoutExercise]
    
    static func == (lhs: Workout, rhs: Workout) -> Bool {
        return lhs.id == rhs.id &&
               lhs.userId == rhs.userId &&
               lhs.date == rhs.date &&
               lhs.mode == rhs.mode &&
               lhs.focus == rhs.focus &&
               lhs.exercises == rhs.exercises
    }
    
    var completedCount: Int {
        exercises.filter { $0.completed }.count
    }
    
    var totalExercises: Int {
        exercises.count
    }
    
    var isComplete: Bool {
        !exercises.isEmpty && completedCount == totalExercises
    }
    
    init(userId: String, date: Date = Date(), mode: EquipmentMode, focus: WorkoutFocus, exercises: [WorkoutExercise]) {
        self.userId = userId
        self.date = date
        self.mode = mode
        self.focus = focus
        self.exercises = exercises
    }
}

