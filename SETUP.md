# MuscleMode Lite - Setup Guide

This guide will help you set up Firebase and the Exercise API for the MuscleMode Lite app.

## Prerequisites

- Xcode 14.0 or later
- iOS 16.0 or later deployment target
- A Firebase project (free tier is fine)
- A RapidAPI account (free tier is fine) for ExerciseDB API

---

## 1. Firebase Setup

### Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or select an existing project
3. Follow the setup wizard

### Step 2: Add iOS App to Firebase

1. In Firebase Console, click the iOS icon to add an iOS app
2. Enter your bundle identifier (e.g., `com.yourname.musclemode`)
3. Download the `GoogleService-Info.plist` file

### Step 3: Add GoogleService-Info.plist to Xcode

1. Open your Xcode project
2. Drag and drop `GoogleService-Info.plist` into the `musclemode` folder in Xcode
3. Make sure "Copy items if needed" is checked
4. Make sure the file is added to your target

### Step 4: Install Firebase SDK

The project uses Swift Package Manager. Add Firebase to your project:

1. In Xcode, go to **File > Add Package Dependencies...**
2. Enter: `https://github.com/firebase/firebase-ios-sdk`
3. Select the following packages:
   - `FirebaseAuth`
   - `FirebaseFirestore`
   - `FirebaseCore`
4. Click "Add Package"

### Step 5: Enable Firebase Services

In Firebase Console:

1. **Authentication:**
   - Go to Authentication > Sign-in method
   - Enable "Email/Password" provider
   - Click "Save"

2. **Firestore Database:**
   - Go to Firestore Database
   - Click "Create database"
   - Start in "Test mode" (for development)
   - Choose a location (closest to you)
   - Click "Enable"

### Step 6: Update App Code

The app already calls `FirebaseApp.configure()` in `musclemodeApp.swift`. Make sure your `GoogleService-Info.plist` is properly added to the project.

---

## 2. Exercise API Setup (ExerciseDB via RapidAPI)

### Step 1: Create RapidAPI Account

1. Go to [RapidAPI](https://rapidapi.com/)
2. Sign up for a free account

### Step 2: Subscribe to ExerciseDB API

1. Go to [ExerciseDB API](https://rapidapi.com/justin-WFnsXH_t6/api/exercisedb)
2. Click "Subscribe to Test" (free tier)
3. Copy your API key from the "X-RapidAPI-Key" section

### Step 3: Add API Key to Project

1. Open `musclemode/Services/ExerciseAPIService.swift`
2. Find the line: `private let apiKey = "YOUR_API_KEY_HERE"`
3. Replace `YOUR_API_KEY_HERE` with your actual RapidAPI key

**Example:**
```swift
private let apiKey = "your-actual-api-key-here"
```

---

## 3. Update Student Information

1. Open `musclemode/Views/SplashView.swift`
2. Update the following lines with your information:
   ```swift
   private let studentName = "Your Name"
   private let zNumber = "Z12345678"
   ```

---

## 4. Build and Run

1. Open the project in Xcode
2. Select your target device or simulator
3. Build the project (⌘B)
4. Run the app (⌘R)

---

## 5. Testing the App

### Test Flow:

1. **Splash Screen:** Should show your name and Z-number for 2 seconds
2. **Authentication:**
   - Create a new account with email/password
   - Or sign in with existing credentials
3. **Workout Generation:**
   - Select equipment mode (Gym/Home/No Equipment)
   - Select workout focus (Full Body/Upper/Lower/etc.)
   - Tap "Generate Workout"
   - Wait for exercises to load (may use mock data if API fails)
4. **Today's Workout:**
   - View the list of exercises
   - Tap an exercise to see details
   - Mark exercises as completed
5. **History:**
   - Complete a workout
   - Check the History tab to see saved workouts
6. **Settings:**
   - Adjust preferences
   - Sign out

---

## Troubleshooting

### Firebase Issues:

- **"FirebaseApp.configure() failed":** Make sure `GoogleService-Info.plist` is in your project and added to the target
- **Authentication not working:** Check that Email/Password is enabled in Firebase Console
- **Firestore errors:** Make sure Firestore is enabled and rules allow read/write (test mode is fine for development)

### API Issues:

- **API calls failing:** The app will automatically fall back to mock data if the API fails
- **No exercises showing:** Check your API key in `ExerciseAPIService.swift`
- **Rate limiting:** Free RapidAPI tier has rate limits; the app uses mock data as fallback

### Build Issues:

- **Missing imports:** Make sure all Firebase packages are installed via SPM
- **Swift version:** Project uses Swift 5.9+ features (async/await)

---

## Project Structure

```
musclemode/
├── Models/
│   ├── EquipmentMode.swift
│   ├── WorkoutFocus.swift
│   ├── Exercise.swift
│   ├── WorkoutExercise.swift
│   └── Workout.swift
├── Services/
│   ├── AuthViewModel.swift
│   ├── WorkoutRepository.swift
│   └── ExerciseAPIService.swift
├── ViewModels/
│   ├── WorkoutViewModel.swift
│   ├── HistoryViewModel.swift
│   └── SettingsViewModel.swift
├── Views/
│   ├── SplashView.swift
│   ├── AuthView.swift
│   ├── MainTabView.swift
│   ├── ModeSelectionView.swift
│   ├── WorkoutSetupView.swift
│   ├── TodaysWorkoutView.swift
│   ├── ExerciseDetailView.swift
│   ├── HistoryView.swift
│   └── SettingsView.swift
└── musclemodeApp.swift
```

---

## Notes

- The app uses **MVVM architecture** with SwiftUI
- All networking uses **async/await** (iOS 15+)
- Firebase persistence is automatic (no manual session management needed)
- The app gracefully falls back to mock exercise data if the API fails
- All user data is stored in Firestore with user-specific collections

---

## Demo Checklist

Before your demo, make sure:

- [ ] Firebase is configured and working
- [ ] You can sign up/login
- [ ] You can generate a workout
- [ ] You can view exercise details
- [ ] You can mark exercises as complete
- [ ] Completed workouts appear in History
- [ ] Settings can be saved
- [ ] Sign out works

Good luck with your demo! 🚀

