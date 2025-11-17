# 🏥 Collaborative Health Management App

> A comprehensive mobile healthcare solution designed for elderly care coordination between patients, caregivers, and family members.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Enabled-FFCA28?logo=firebase)](https://firebase.google.com)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📋 Overview

This is a **production-ready MVP** of a collaborative health management platform that empowers elderly patients and their care networks to coordinate medical care, track medications, monitor health metrics, and communicate effectively—all within a unified mobile experience.

Built with **Flutter** and **Firebase**, the app features an offline-first architecture, real-time synchronization, and sophisticated medication scheduling capabilities that rival commercial healthcare applications.

### 🎯 Target Audience

- **Elderly Patients** - Primary users requiring health monitoring and medication management
- **Caregivers** - Professional or family caregivers coordinating patient care
- **Family Members** - Relatives staying informed and involved in care decisions

---

## ✨ Key Features

### 🔐 Authentication & Onboarding
- Email/password authentication with verification
- Google Sign-In integration
- Apple Sign-In support
- Guided multi-step onboarding flow
- Role-based access control (Patient, Caregiver, Family)

### 👥 Group-Based Collaboration
- **Create or join care groups** using invitation codes
- **Multi-user coordination** - Multiple caregivers can collaborate on patient care
- **Activity logging** - Track who did what and when
- **Role management** - Different permissions for patients, caregivers, and family

### 💊 Advanced Medication Management
One of the most sophisticated features of the app:
- **Multiple medication types**: Pills, liquids, injections
- **Complex scheduling patterns**:
  - Daily with multiple dosages (e.g., 3x per day)
  - Specific days of the week (e.g., Mon/Wed/Fri)
  - Custom intervals (every X hours/days/weeks)
- **Food timing requirements** (before/after/with meals)
- **Smart reminders** with customizable advance notifications
- **Alarm integration** for critical medications
- **Timezone-aware scheduling**
- **Medication adherence tracking** (7-day and 30-day metrics)

### 📅 Calendar & Event Management
- **Medical appointments** with location and notes
- **Daily routines** (hygiene, exercise, meals, etc.)
- **Recurring events** with flexible patterns
- **Status tracking**: Pending, Completed, Skipped, Rescheduled
- **Occurrence-based system** for historical tracking

### 🏥 Clinical Health Assessments
Professional-grade clinical screening tools:
1. **GDS-5** - Geriatric Depression Scale (5-item)
2. **ADL/IADL** - Activities of Daily Living assessment
3. **Mini-Cog** - Cognitive screening test
4. **NPI-Q** - Neuropsychiatric Inventory Questionnaire

**Health Dashboard Features:**
- Overall health status visualization
- Trend tracking over time
- Concerning areas alerts
- Data completeness indicators
- Medication adherence metrics

### 💬 Real-Time Communication
- **Group chat** - One-on-one messaging between members
- **Active status indicators**
- **Real-time message delivery** via Firestore streams
- **Conversation history**
- **Unread message tracking**

### 📊 Patient Profile & Medical History
- Comprehensive medical history
- Allergy tracking
- Current conditions management
- Emergency contacts
- Current medications list
- Health summary cards

### 🏠 Smart Home Dashboard
- **Daily statistics** (medications taken, tasks completed)
- **Mood tracking widget** with daily logging
- **Sleep quality tracking**
- **"Migo Assistant"** - AI assistant interface (coming soon)
- **Quick day organization** view

### 📴 Offline-First Architecture
- **Local SQLite database** (Drift) for all critical data
- **Automatic background sync** when online
- **Conflict resolution** strategies
- **Dirty tracking** for pending changes
- Works seamlessly without internet connection

---

## 🛠 Technology Stack

### Frontend
- **Flutter 3.x** - Cross-platform mobile framework
- **Dart 3.x** - Programming language
- **Material Design 3** - Modern UI/UX design system
- **Google Fonts** (Poppins) - Typography

### State Management & Architecture
- **Riverpod** - Reactive state management
- **Freezed** - Code generation for immutable classes
- **Go Router** - Declarative routing with deep linking
- **Clean Architecture** - Feature-based modular design

### Backend & Database
- **Firebase Authentication** - Email, Google, Apple Sign-In
- **Cloud Firestore** - Real-time NoSQL database
- **Cloud Functions** - Serverless backend logic
- **Drift (Moor)** - Type-safe SQLite for offline support

### Development Tools
- **Firebase Emulators** - Local development environment
- **Build Runner** - Code generation
- **JSON Serializable** - Model serialization

---

## 🏗 Architecture & Code Quality

### Clean Architecture Pattern

The project follows **Clean Architecture** principles with a **feature-based modular structure**:

```
lib/
├── core/                          # Shared infrastructure
│   ├── config/                   # Environment & app configuration
│   ├── errors/                   # Centralized error handling
│   ├── router/                   # App-wide routing (37+ routes)
│   ├── services/                 # Initialization & core services
│   ├── theme/                    # Theming system (light/dark)
│   └── widgets/                  # Shared UI components
│
└── features/                      # Business features (9 modules)
    ├── auth/                     # Authentication & authorization
    ├── calendar/                 # Scheduling & events
    ├── chat/                     # Real-time messaging
    ├── group/                    # Group management
    ├── health/                   # Health assessments
    ├── help/                     # Help & support
    ├── home/                     # Dashboard
    ├── profile/                  # User & patient profiles
    └── settings/                 # App settings
```

### Each Feature Module Contains:
```
feature/
├── presentation/        # UI Layer
│   ├── screens/        # Screen widgets
│   ├── widgets/        # Feature-specific widgets
│   └── providers/      # Riverpod providers & state
├── domain/             # Business Logic Layer
│   ├── entities/       # Business models
│   ├── repositories/   # Repository interfaces
│   └── usecases/       # Business use cases
└── data/               # Data Layer
    ├── models/         # Data models (Firestore/SQLite)
    ├── repositories/   # Repository implementations
    └── datasources/    # Remote & local data sources
```

### Code Quality Highlights
- ✅ **Type Safety** - Extensive use of sealed classes and Freezed models
- ✅ **Dependency Injection** - Provider-based DI with Riverpod
- ✅ **Error Handling** - Comprehensive failure types and Either pattern
- ✅ **Separation of Concerns** - Clear boundaries between layers
- ✅ **Immutability** - All models are immutable with copyWith
- ✅ **Code Generation** - Reduced boilerplate with build_runner

---

## 📊 Project Statistics

- **237 Dart files** - Well-organized codebase
- **37+ screens** - Complete user journey coverage
- **9 feature modules** - Highly modular architecture
- **37+ routes** - Comprehensive navigation
- **14 Firestore collections** - Rich data model
- **6 local database tables** - Robust offline support

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** (3.x or higher)
- **Dart SDK** (3.x or higher)
- **Firebase CLI** (for emulators)
- **Android Studio** / **Xcode** (for platform-specific builds)
- **Git**

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/Demo-ALL-APP.git
   cd Demo-ALL-APP
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (Freezed, JSON serializable, etc.)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Firebase Setup**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Enable Authentication (Email/Password, Google, Apple)
   - Create a Firestore database
   - Download and configure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Run `flutterfire configure` to generate `firebase_options.dart`

5. **Run the app**
   ```bash
   flutter run
   ```

### Development Mode with Emulators

For local development without cloud dependencies:

1. **Install Firebase Emulators**
   ```bash
   npm install -g firebase-tools
   firebase init emulators
   ```

2. **Start emulators**
   ```bash
   firebase emulators:start
   ```

3. **Enable development mode** in the app configuration
   - Set `DEVELOPMENT = true` in environment config
   - The app will auto-connect to local emulators
   - Auto-login feature available for faster testing

---

## 💡 Technical Highlights for Developers

### 1. **Complex Domain Modeling**
The medication scheduling system demonstrates advanced domain modeling with:
- **Sealed classes** for frequency patterns (EveryDay, SpecificDays, CustomInterval)
- **Union types** using Freezed for type-safe scheduling logic
- **Time zone handling** for accurate scheduling across regions

### 2. **Offline-First Architecture**
- **Dual database system** - Firestore for cloud, Drift for local
- **Sync engine** - Automatic bidirectional synchronization
- **Conflict resolution** - Last-write-wins with dirty tracking
- **WAL mode** - SQLite Write-Ahead Logging for concurrent access

### 3. **Healthcare Domain Expertise**
Implementation of validated clinical assessment tools:
- **GDS-5** - Depression screening following geriatric standards
- **ADL/IADL** - Daily living activities assessment
- **Mini-Cog** - Cognitive impairment detection (3-word recall + clock drawing)
- **NPI-Q** - Behavioral symptom tracking for dementia care

### 4. **Real-Time Features**
- **Firestore streams** for live data updates
- **Optimistic updates** for responsive UI
- **Presence detection** for active users
- **Real-time chat** with minimal latency

### 5. **Security & Privacy**
- **Role-based access control** - Patients, Caregivers, Family roles
- **Group-based data isolation** - Users only see their group's data
- **Firebase Security Rules** - Server-side data protection
- **Email verification** - Account validation
- **Secure authentication** - Firebase Auth with multiple providers

### 6. **Developer Experience**
- **Development mode** - Skip email verification, auto-login
- **Emulator support** - Full local development environment
- **Comprehensive routing** - Type-safe navigation with Go Router
- **Debug logging** - Configurable logging levels
- **Hot reload** - Flutter's instant development feedback

---

## 📱 Screenshots

> Screenshots coming soon. The app features a clean, modern Material Design 3 interface with intuitive navigation and accessibility in mind.

---

## 🗺 Roadmap & Future Enhancements

### Current Status: **MVP Complete** ✅

### Planned Features:
- [ ] AI-powered "Migo Assistant" for health insights
- [ ] Push notifications for medication reminders
- [ ] PDF report generation for medical appointments
- [ ] Integration with health devices (blood pressure, glucose monitors)
- [ ] Medication refill reminders
- [ ] Multi-language support
- [ ] Data export (CSV, PDF)
- [ ] Caregiver shift scheduling
- [ ] Video call integration for telemedicine

---

## 🧪 Testing

**Current Status**: Testing infrastructure ready for implementation

**Recommended Test Coverage**:
- Unit tests for business logic and use cases
- Widget tests for UI components
- Integration tests for feature flows
- End-to-end tests for critical user journeys

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 About the Developer

This project demonstrates expertise in:
- ✅ Modern mobile development with Flutter
- ✅ Clean architecture and SOLID principles
- ✅ Complex business logic implementation
- ✅ Healthcare/medical domain knowledge
- ✅ Real-time systems and offline-first design
- ✅ State management patterns
- ✅ Firebase backend integration
- ✅ Production-ready code quality

---

## 📞 Contact

For inquiries about this project or collaboration opportunities:

- **GitHub**: [Your GitHub Profile]
- **LinkedIn**: [Your LinkedIn Profile]
- **Email**: [Your Email]

---

<div align="center">

**Built with ❤️ using Flutter**

*Empowering better healthcare through technology*

</div>
