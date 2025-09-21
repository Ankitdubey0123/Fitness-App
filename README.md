# flutter_fit

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
"# Fitness-App" 



## Overview


This is a fully functional **Health & Fitness Flutter app** built as part of the Flutter task. The app allows users to:

- Login and signup using **Firebase Authentication**
- View a **paginated list of health assessments** from Firestore
- Explore **assessment details** with Hero animation, challenges, and workouts
- Mark assessments as **favorites** stored locally
- View and **book appointments** with available dates from Firestore
- Offline caching for assessments and smooth UI transitions

---

## Figma Design
The UI follows the Figma design precisely:
[Figma Link](https://www.figma.com/file/PI0W5LodE1yWi5GY0ZCP1p/Flutter-task)

---

## Architecture
- **Clean Architecture**:
  - **Data Layer**: Firebase Firestore and Auth integration
  - **Domain Layer**: Models for Assessment, Appointment, and Detail
  - **Presentation Layer**: Flutter Widgets with Riverpod ViewModels
- **Repository Pattern**: Handles all Firestore operations
- **ViewModels (StateNotifier)**: Manage state, caching, and UI updates

---

## State Management
- **Riverpod** for dependency injection and state management
- **StateNotifier** used for ViewModels:
  - `AssessmentViewModel` – handles assessment list, pagination, favorites
  - `AssessmentDetailViewModel` – handles individual assessment detail and local favorites
  - `AppointmentViewModel` – handles appointment listing and booking
- Providers used to expose data to widgets efficiently

---

## Features
### Authentication
- Email/password login & signup
- Firebase Authentication integration
- Smooth transition and loading animations

### Assessment Module
- **List Screen**:  
  - Paginated list from Firestore  
  - Shimmer/loading placeholders  
  - Pull-to-refresh  
- **Detail Screen**:  
  - Hero animation for images  
  - Challenges & Workouts tabs with animated list  
  - Favorite marking stored locally

### Appointment Module
- List of appointments from Firestore
- Horizontal date selector for the next 14 days
- Booking functionality stored under authenticated user
- Calendar-like view for available dates

### Design & Responsiveness
- Fully responsive on small phones, large phones, and tablets
- Consistent theme with Figma design for colors, typography, and spacing
- Smooth animated transitions between tabs and screens

---

## Challenges Faced
- Implementing **Hero animations** for dynamically loaded images
- Managing **offline caching** and pagination with Firestore
- Properly syncing **favorites locally** while keeping UI reactive
- Implementing appointment booking with Firestore writes
- Ensuring **responsiveness** across multiple screen sizes

