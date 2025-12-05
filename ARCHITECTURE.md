# MuscleMode Lite - Architecture Overview

## Architecture Pattern: MVVM (Model-View-ViewModel)

The app follows a clean MVVM architecture with SwiftUI, separating concerns into Models, Views, ViewModels, and Services.

---

## Project Structure

### Models (`Models/`)

**Data structures representing the app's domain:**

- `EquipmentMode.swift` - Enum for workout equipment options (Gym, Home, No Equipment)
- `WorkoutFocus.swift` - Enum for workout focus areas (Full Body, Upper, Lower, Push, Pull, Legs)
- `Exercise.swift` - Model for exercises from the API (name, muscle group, description, equipment)
- `WorkoutExercise.swift` - Exercise within a workout with completion tracking
- `Workout.swift` - Complete workout with exercises, date, mode, focus, and completion status

### Services (`Services/`)

**Business logic and external integrations:**

- `AuthViewModel.swift` - Firebase Authentication wrapper
  - Handles sign up, sign in, sign out
  - Observes auth state changes
  - Provides current user ID

- `WorkoutRepository.swift` - Firestore data persistence
  - `saveWorkout()` - Save workout to Firestore
  - `fetchRecentWorkouts()` - Get user's workout history
  - `updateWorkout()` - Update existing workout

- `ExerciseAPIService.swift` - External API integration
  - `fetchExercises()` - Fetch exercises from ExerciseDB API
  - Filters exercises by mode and focus
  - Falls back to mock data if API fails

### ViewModels (`ViewModels/`)

**State management for views:**

- `WorkoutViewModel.swift` - Manages workout generation and state
  - `generateWorkout()` - Creates workout from API/mock data
  - `toggleExerciseCompletion()` - Marks exercises complete
  - `saveWorkout()` - Persists workout to Firestore

- `HistoryViewModel.swift` - Manages workout history
  - `loadWorkouts()` - Fetches user's workout history from Firestore

- `SettingsViewModel.swift` - Manages user preferences
  - `loadSettings()` - Loads user preferences from Firestore
  - `saveSettings()` - Saves preferences to Firestore

### Views (`Views/`)

**SwiftUI user interface:**

- `SplashView.swift` - Intro screen with student info
- `AuthView.swift` - Login/Signup screen
- `MainTabView.swift` - Main tab navigation container
- `WorkoutFlowView.swift` - Workout generation flow
- `ModeSelectionView.swift` - Equipment mode selection
- `WorkoutSetupView.swift` - Workout focus selection and generation
- `TodaysWorkoutView.swift` - List of exercises for today's workout
- `ExerciseDetailView.swift` - Detailed view of a single exercise
- `HistoryView.swift` - List of past workouts
- `SettingsView.swift` - User settings and preferences

---

## Data Flow

### Authentication Flow

1. App launches → `SplashView` (2 seconds)
2. Check auth state → If authenticated → `MainTabView`, else → `AuthView`
3. User signs up/logs in → `AuthViewModel` handles Firebase Auth
4. On success → Navigate to `MainTabView`

### Workout Generation Flow

1. User taps "Start Workout" → `ModeSelectionView` (sheet)
2. User selects mode → `WorkoutSetupView` (sheet)
3. User selects focus → Taps "Generate Workout"
4. `WorkoutViewModel.generateWorkout()`:
   - Calls `ExerciseAPIService.fetchExercises()`
   - Converts `Exercise` → `WorkoutExercise`
   - Creates `Workout` object
   - Updates `currentWorkout` published property
5. Sheet dismisses → `WorkoutFlowView` detects `currentWorkout != nil`
6. Shows `TodaysWorkoutView` with exercise list

### Exercise Completion Flow

1. User taps checkbox on exercise → `WorkoutViewModel.toggleExerciseCompletion()`
2. Updates `WorkoutExercise.completed` property
3. UI updates via `@Published` property
4. When all exercises complete → "Workout Complete" button appears
5. User taps button → `WorkoutViewModel.updateAndSaveWorkout()`
6. Saves to Firestore via `WorkoutRepository`

### History Flow

1. User navigates to History tab
2. `HistoryView` loads → `HistoryViewModel.loadWorkouts()`
3. Fetches from Firestore via `WorkoutRepository.fetchRecentWorkouts()`
4. Displays list of past workouts with completion status

---

## Key Features

### 1. Firebase Integration

- **Authentication:** Email/password via Firebase Auth
- **Persistence:** Firestore for workouts and user settings
- **State Management:** Automatic auth state observation

### 2. External API Integration

- **ExerciseDB API:** Fetches exercise data via RapidAPI
- **Error Handling:** Graceful fallback to mock data
- **Filtering:** Client-side filtering by equipment mode and muscle groups

### 3. SwiftUI Best Practices

- **@StateObject** for view-owned ViewModels
- **@ObservedObject** for shared ViewModels
- **@Published** for reactive state updates
- **async/await** for all networking operations
- **@MainActor** for UI-related ViewModels

### 4. Navigation

- **NavigationStack** for iOS 16+ navigation
- **TabView** for main app sections
- **Sheet** presentations for modal flows
- **Programmatic navigation** based on state

---

## State Management

### Published Properties

ViewModels use `@Published` properties to notify views of state changes:

- `AuthViewModel.isAuthenticated` - Controls auth flow
- `WorkoutViewModel.currentWorkout` - Controls workout display
- `WorkoutViewModel.isLoading` - Shows loading indicators
- `WorkoutViewModel.errorMessage` - Displays error alerts

### View State

Views use `@State` for local UI state:

- `@State private var selectedMode` - Selected equipment mode
- `@State private var showModeSelection` - Sheet presentation
- `@State private var selectedExercise` - Exercise detail navigation

---

## Error Handling

### API Errors

- Network failures → Fallback to mock data
- Invalid responses → Error message displayed
- Rate limiting → Mock data used

### Firebase Errors

- Auth errors → Displayed in alert
- Firestore errors → Logged and displayed
- Network issues → Handled gracefully

---

## Testing Considerations

### Demo-Ready Features

✅ All screens implemented
✅ Navigation flows working
✅ Firebase Auth integration
✅ Firestore persistence
✅ API integration with fallback
✅ Exercise completion tracking
✅ Workout history display
✅ Settings persistence

### Potential Improvements

- Unit tests for ViewModels
- Integration tests for API service
- UI tests for critical flows
- Error recovery mechanisms
- Offline mode support

---

## Code Walkthrough Points

When demonstrating the code, highlight:

1. **MVVM Separation:** Show how Models, Views, ViewModels, and Services are separated
2. **Firebase Integration:** Point out `AuthViewModel` and `WorkoutRepository`
3. **API Service:** Show `ExerciseAPIService` with async/await
4. **State Management:** Explain `@Published` and reactive updates
5. **Navigation:** Show how state drives navigation (workout generation flow)
6. **Error Handling:** Demonstrate fallback to mock data

---

## File Organization

All files are organized by responsibility:

```
musclemode/
├── Models/          # Data structures
├── Services/        # Business logic & external APIs
├── ViewModels/     # State management
├── Views/          # UI components
└── musclemodeApp.swift  # App entry point
```

This structure makes it easy to:
- Find related code
- Understand dependencies
- Add new features
- Maintain and test

---

## Dependencies

- **Firebase iOS SDK** (via SPM):
  - FirebaseAuth
  - FirebaseFirestore
  - FirebaseCore

- **SwiftUI** (built-in)
- **Foundation** (built-in)
- **Combine** (built-in)

---

This architecture provides a solid foundation for the app and makes it easy to extend with additional features in the future.

