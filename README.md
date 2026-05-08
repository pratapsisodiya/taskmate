# TaskMate - Flutter Task Manager App


A simple Flutter mobile application built as an internship assignment to manage tasks with Firebase Authentication, Cloud Firestore, and a REST API integration.

## Features

- **User Authentication**: Sign up, Login, and Logout using Firebase Authentication.
- **Task Management**: Create, Read, Update, Delete (CRUD), and mark tasks as completed using Cloud Firestore.
- **REST API Integration**: Fetches and displays a random motivational quote from [Quotable API](https://api.quotable.io/random).
- **Clean UI**: Responsive and clean user interface built with Flutter.

## Setup Instructions

### Prerequisites
- Flutter SDK installed.
- A Firebase project created in the Firebase Console.

### 1. Clone the repository
\`\`\`bash
git clone <your-github-repo-link>
cd taskmate
\`\`\`

### 2. Install Dependencies
\`\`\`bash
flutter pub get
\`\`\`

### 3. Firebase Configuration
This app uses Firebase. You need to link it to your own Firebase project:
1. Install the FlutterFire CLI if you haven't already: \`dart pub global activate flutterfire_cli\`
2. Run the configuration command in the root of the project:
\`\`\`bash
flutterfire configure
\`\`\`
3. Select your Firebase project and the platforms you want to support (Android/iOS).
4. This will generate the correct \`lib/firebase_options.dart\` file and configure the native android/ios folders.
5. Make sure to enable **Email/Password Authentication** and **Cloud Firestore** in your Firebase console.

### 4. Run the App
\`\`\`bash
flutter run
\`\`\`

### 5. Build APK
\`\`\`bash
flutter build apk
\`\`\`
The APK will be generated at \`build/app/outputs/flutter-apk/app-release.apk\`.

## Folder Structure
- \`lib/models/\`: Data models (TaskModel).
- \`lib/screens/\`: UI screens (Login, Signup, Home, TaskForm).
- \`lib/services/\`: Business logic and API calls (AuthService, FirestoreService, ApiService).
- \`lib/widgets/\`: Reusable UI components (TaskTile).
- \`lib/main.dart\`: Application entry point.
