# MuscleMode Lite

## App Overview

### Description

MuscleMode Lite is a simple workout planner that generates daily routines based on the user’s workout focus and equipment access (Gym / Home / No Equipment). Instead of scrolling through random workout videos or notes, users can quickly set up a workout for the day, see a clear list of exercises (with sets and reps), and mark each exercise as completed.

### App Evaluation

- **Category:** Health & Fitness
- **Core Problem:** Beginners and casual lifters often go to the gym or work out at home without a structured routine. This leads to confusion, wasted time, and inconsistent progress.
- **Target Users:** Beginner–intermediate users who want a guided workout plan, especially students or busy people who don’t want to design programs themselves.
- **Why this app is useful:** It reduces decision fatigue by answering “What should I do today?” with a simple generated workout. Users can follow a clear list and slowly build consistency.
- **Scope & Feasibility:** The MVP only needs static or lightly structured exercise data and simple UI flows (select → generate → complete). Advanced features (history, favorites, difficulty levels, videos) can be added as stretch goals in later milestones.

---

## App Spec

### 1. User Features (User Stories)

#### Required (MVP)

- [ ] As a user, I want to **choose my equipment setting** (Gym / Home / No Equipment), so the exercises match what I have access to.
- [ ] As a user, I want to **select my workout focus** (Full Body, Upper, Lower, Push, Pull, Legs), so I can target specific muscle groups.
- [ ] As a user, I want the app to **generate a workout** (list of exercises with sets/reps), so I know exactly what to do today.
- [ ] As a user, I want to **view today’s workout** in one place, so I can easily follow it while exercising.
- [ ] As a user, I want to **mark exercises as completed**, so I can track my progress through the workout.
- [ ] As a user, I want to **see basic exercise details** (name, muscle group, short description), so I have an idea of how to perform each movement.
- [ ] As a user, I want to **see a simple history of recent workouts** (e.g., last few days), so I can remember what I did.

#### Optional / Stretch Features

- [ ] As a user, I want to **set my default equipment** and **difficulty** (Beginner / Intermediate), so I don’t have to reselect it every time.
- [ ] As a user, I want to **save favorite workout templates**, so I can reuse routines I really like.
- [ ] As a user, I want to **edit a generated workout** (remove or swap exercises), so my workout can match my preferences.
- [ ] As a user, I want to **see GIFs or videos** demonstrating exercises, so I can check my form visually.
- [ ] As a user, I want to **track weights or notes** for certain exercises, so I can see my strength progress over time.
- [ ] As a user, I want to **see streaks or small achievement badges**, to stay motivated and consistent.

---

### 2. Screens & Navigation Flows

#### Screens (MVP)

1. **Welcome / Mode Selection Screen**
   - Asks: “Where are you working out today?”
   - Options: Gym, Home, No Equipment.
   - Sets a temporary or default mode for the current session.

2. **Workout Setup Screen**
   - User chooses workout focus:
     - Full Body, Upper, Lower, Push, Pull, Legs (or similar).
   - Optional: Difficulty (Beginner / Intermediate).
   - Button: `Generate Workout`.

3. **Today’s Workout Screen**
   - Displays:
     - Workout summary (e.g., “Gym · Upper Body · 6 exercises”).
     - List of exercises: name, sets x reps, muscle group.
   - Each exercise has:
     - Checkbox/indicator to mark as complete.
     - Tappable row to view exercise details.
   - Bottom: progress (“3/6 completed”) and `Workout Complete` button.

4. **Exercise Detail Screen**
   - Shows:
     - Exercise name.
     - Muscle group and equipment.
     - Sets x reps.
     - Short “How to perform” description.
   - (Stretch) Placeholder or thumbnail for GIF/video.

5. **History Screen**
   - List of recent workouts:
     - Date.
     - Workout type (e.g., “Home · Full Body”).
     - Completion status (e.g., “6/6 done”).
   - Can be reached via a bottom tab or a menu.

6. **Settings Screen (Simple)**
   - Default equipment setting.
   - Default difficulty.
   - Clear history button (optional).

---

#### Navigation Flows

**Primary Flow (MVP):**

1. App Launch → **Welcome / Mode Selection Screen**
2. User selects equipment mode (Gym/Home/No Equipment) → **Workout Setup Screen**
3. User selects workout focus (e.g., Upper) → taps `Generate Workout`
4. App navigates to **Today’s Workout Screen** with a generated exercise list
5. User taps an exercise to see **Exercise Detail Screen**, then returns
6. User checks off exercises as completed
7. User taps `Workout Complete` (optional simple confirmation/end state)

**Other Flows:**

- From **Today’s Workout Screen** → navigate to **History** (via bottom tab or menu).
- From **Today’s Workout Screen** or **History** → navigate to **Settings**.

---

## Wireframes

![Welcome / Mode Selection](/wireframes/homescreen.png)
![Workout Setup](wireframes/workout_setup.png)
![Today’s Workout](wireframes/todays_workout.png)
![Exercise Detail](wireframes/exercise_detail.png)
![History](wireframes/history.png)
![Settings](wireframes/settings.png)


### Screens

1. **Welcome / Mode Selection**
2. **Workout Setup**
3. **Today’s Workout**
4. **Exercise Detail**
5. **History**
6. **Settings**

   # 🚀 Build Sprint 1 – Progress (Unit 9)

## ✅ Completed User Stories (Sprint 1)

- [x] User can select workout mode (Gym / Home / No Equipment)
- [x] User can select workout focus (Full Body, Upper, Lower, etc.)
- [x] User can generate a workout list based on their selections
- [x] User can view today’s workout (list of exercises with sets/reps)
- [x] User can tap an exercise to view basic details
- [x] User can mark exercises as completed
- [x] User can view workout history
- [x] User can adjust default settings

*(Only check off what you actually built — update these as you complete features.)*

---

## 🎥 Sprint 1 Demo Videos / GIFs

> Add a short GIF or screen recording for each screen built in Sprint 1.


![final5](https://github.com/user-attachments/assets/34d5d2e0-1b97-4622-bfa7-a083c6a3a681)


---

## 📌 Sprint 2 Planning (Next Unit)

For Sprint 2, we created a new milestone and added the following issues to the Project Board:

- Add ability to mark exercises as completed
- Save completed workouts to history
- Build simple History screen UI
- Add Settings screen functionality (default equipment/difficulty)
- Polish Today’s Workout UI (icons, spacing, design)
- Add navigation polish & UX improvements
- Implement difficulty logic (Beginner / Intermediate)

All issues have been:
- Created  
- Assigned to team members  
- Added to the Project Board  
- Linked to the **Sprint 2 milestone**  

---

## 🧠 Debugging & AI Usage

During Sprint 1, AI was used to:
- Debug SwiftUI navigation errors
- Fix state management issues passing workout data between screens
- Resolve layout issues in Today’s Workout and Exercise Detail screens
- Clarify logic for filtering exercises based on mode and focus

AI contributed as a debugging assistant and learning tool, not as a code generator for the entire project.

# 🚀 Build Sprint 2 – Progress & Demo Day Prep (Unit 9)

## ✅ Completed User Stories (Sprint 2)

- [x] User can mark exercises as completed
- [x] User can see updated visual feedback when an exercise is marked complete
- [x] User can navigate through the full workout flow without errors
- [x] User can view workout history
- [x] User can adjust default settings
- [x] User can save completed workouts (WIP for next sprint)


# 🎬 Demo Day Practice Video (Unit 10)

As part of Demo Day preparation, we created a **2–4 minute narrated walkthrough** of the current MuscleMode Lite progress.  

This demo video covers:
- Overall app flow  
- Mode selection  
- Workout focus selection  
- Generated workout list  
- Exercise details  
- Exercise completion interaction  
- What features are still in progress  
- A brief roadmap for the final project  

👉 **Watch the Demo Day Practice Video:**  
**[https://youtu.be/](https://www.youtube.com/watch?v=9unlkQqSwMU)**

# 📦 Final Project — Milestone 6 (Unit 10)

## 🎥 Final Demo Presentation

Here is the final project presentation demonstrating login/signup, workout generation, exercise list + detail screen, backend integration, and a code overview:

🔗 **Demo Video:** *[Final Mobile App Project](https://www.youtube.com/watch?v=fQMGL9u7A-Q)]*  
*(Recorded with narration, full app walkthrough & explanation.)*

---

## 🔐 Authentication & Backend

MuscleMode Lite now supports user accounts using **Firebase Authentication**, allowing users to sign up and log in securely.  
Workout sessions are stored using **Firebase Firestore**, supporting history tracking and future progress analytics.

---

## 🌍 External API Integration

The workout generator retrieves exercise data from an **external exercise API** based on:

- Equipment (Gym / Home / No Equipment)
- Workout focus (Upper, Lower, Push, Pull, Legs, Full Body)

This API response dynamically populates the Today's Workout screen.

---

## 📱 Core Screens Included

| Screen | Summary |
|-------|---------|
| **Splash / Intro** | Displays project title + student info |
| **Login / Signup** | Firebase Auth for secure access |
| **Workout Setup / Summary** | User selects equipment + workout type |
| **Today's Workout (List View)** | API-based generated exercise routine |
| **Exercise Detail Screen** | Description, sets/reps, muscle group |
| **History Screen (WIP)** | For saved past workout sessions |

---

## 🧩 Feature Completion Status

### Completed
- [x] Splash/Intro Screen
- [x] Login / Signup (Firebase Auth)
- [x] External API integration
- [x] Workout setup → routine generator flow
- [x] List view of dynamic exercises
- [x] Exercise detail screen
- [x] Firestore backend connection
- [x] Demo video recorded & linked
- [x] README updated for Unit 10
- [x] Full workout history screen

### In Progress / Future Enhancements
- [ ] Full workout history screen
- [ ] User preferences (difficulty, default mode)
- [ ] Streak/history stats tracking
- [ ] UI polish & animations
- [ ] Video/GIF exercise previews

---

## 🧠 Code Structure Overview

- Project built using **SwiftUI + MVVM pattern**
- `AuthViewModel.swift` → login/signup logic + Firebase state
- `ExerciseAPIService.swift` → async API request + JSON decode
- `WorkoutRepository.swift` → Firestore read/write for workouts
- Views are modular and reactive using `@StateObject` & `@ObservedObject`

> This structure keeps UI lightweight and logic maintainable as features scale.

---

## 🚀 Reflection

> Building MuscleMode Lite helped me learn how to combine API calls, Firebase login, backend storage, and SwiftUI navigation into a working mobile app. I became comfortable with MVVM design, async networking, Firestore integration, and debugging UI/state flow in SwiftUI. This project gave me hands-on practice building app architecture from scratch and prepared the foundation for future feature growth.

---

## 🗂 Submission Checklist

| Task | Status |
|------|--------|
| Project board updated | ✔ |
| Issues assigned & tracked | ✔ |
| Completed user stories checked off | ✔ |
| Demo video linked | ✔ |
| README updated with Milestone 6 section | ✔ |
| Final upload to Canvas | 🔜 After link added |

---

## 🔜 Future Work Roadmap

- Workout streaks + progress metrics  
- Difficulty scaling system  
- Complete History screen w/ charts  
- TestFlight release for beta users  


