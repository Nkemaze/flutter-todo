# Beginner-Friendly Flutter Todo App with Firebase

This is a simple Todo application built with Flutter and Firebase. It's designed for beginners to learn how to connect a Flutter app to a real-time database and handle user authentication.

## 🚀 Features

*   **User Registration & Login:** Create an account and sign in securely.
*   **Real-time Tasks:** Add, complete, and delete tasks with instant updates.
*   **User-Specific Data:** Each user sees only their own tasks.
*   **Clean UI:** Simple Material Design interface.

---

## 🛠️ Firebase Setup Instructions (Step-by-Step)

Follow these steps to connect this app to your own Firebase project:

1.  **Create a Firebase Project:**
    *   Go to the [Firebase Console](https://console.firebase.google.com/).
    *   Click "Add project" and follow the prompts to create one.

2.  **Enable Email/Password Authentication:**
    *   In the Firebase Sidebar, go to **Build > Authentication**.
    *   Click "Get Started", then go to the "Sign-in method" tab.
    *   Select **Email/Password** and enable it.

3.  **Create a Firestore Database:**
    *   Go to **Build > Firestore Database**.
    *   Click "Create database".
    *   Choose "Start in test mode" (for learning) and select a location.

4.  **Install Firebase CLI:**
    *   Install Node.js if you haven't already.
    *   Run `npm install -g firebase-tools` in your terminal.
    *   Log in by running `firebase login`.

5.  **Run `flutterfire configure`:**
    *   In your project root directory, run `dart pub global activate flutterfire_cli`.
    *   Then run `flutterfire configure`.
    *   Select your Firebase project and follow the steps to generate `firebase_options.dart`.

6.  **Connect Firebase to Flutter:**
    *   The app already includes the initialization code in `lib/main.dart`.
    *   Ensure you have imported the generated `firebase_options.dart` in `main.dart` if you are running it locally.

7.  **Add Required Packages:**
    *   The following packages are already added to `pubspec.yaml`:
        *   `firebase_core`: To initialize Firebase.
        *   `firebase_auth`: For login and registration.
        *   `cloud_firestore`: For the real-time database.

---

## 📖 Important Concepts Explained

### 1. What is Firebase Authentication?
It's a service that handles user accounts for you. Instead of building your own secure system to store passwords, Firebase does it safely. It allows users to "Sign Up" (create a new account) and "Login" (access an existing account).

### 2. What are Firestore Collections and Documents?
Think of Firestore as a giant filing cabinet:
*   **Collections:** These are like folders (e.g., a "users" folder).
*   **Documents:** These are like individual files inside folders (e.g., a specific user's file).
*   In this app, we have a `users` collection. Inside each user's document, we have a `tasks` sub-collection.

### 3. How does `StreamBuilder` work?
A `Stream` is like a pipe where data flows whenever there's a change. `StreamBuilder` is a Flutter widget that "listens" to this pipe.
*   When you add a task in Firestore, the data flows through the stream.
*   `StreamBuilder` catches it and automatically rebuilds the UI to show the new task. You don't need to refresh!

### 4. Flutter Navigation
Navigation is how we move between screens.
*   `Navigator.push`: Moves to a new screen (e.g., going from Login to Register).
*   `Navigator.pop`: Goes back to the previous screen.

---

## 📂 Project Structure

*   `lib/main.dart`: The starting point. It initializes Firebase and decides whether to show the Login or Home page.
*   `lib/firebase_service.dart`: Contains all the "logic" for talking to Firebase (adding tasks, logging in, etc.).
*   `lib/login_page.dart`: The screen for existing users to sign in.
*   `lib/register_page.dart`: The screen for new users to create an account.
*   `lib/home_page.dart`: The main screen where you see and manage your tasks.

## 🏃 How to Run the App

1.  Clone this repository.
2.  Follow the **Firebase Setup Instructions** above.
3.  Run `flutter pub get` to install dependencies.
4.  Run `flutter run` on your emulator or physical device.

Enjoy building with Flutter and Firebase! 🚀
