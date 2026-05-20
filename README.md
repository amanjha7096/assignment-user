# Assignment

A Flutter application for Google-authenticated user management. Built with Clean Architecture, BLoC state management, and Firebase.

Auth events are written to Firestore and consumed by the standalone admin dashboard at [`../admin`](../admin).

---

## Tech Stack

| Layer | Library |
|---|---|
| State management | `flutter_bloc` |
| Routing | `go_router` |
| Auth | `firebase_auth` + `google_sign_in` |
| Database | `cloud_firestore` |
| DI | `get_it` (`setupLocator` in `di_container.dart`) |

---

## Architecture

Follows **Clean Architecture** with a **feature-first** directory layout. Dependency flow is strictly one-directional — outer layers depend on inner layers, never the reverse.

```
┌──────────────────────────────────────────┐
│              PRESENTATION                │
│                                          │
│  LoginScreen  ProfileScreen              │
│  GoogleSignInButton                      │
│                                          │
│  AuthBloc                                │
│    events: AuthCheckRequested            │
│            AuthSignInRequested           │
│            AuthSignOutRequested          │
│    states: AuthInitial                   │
│            AuthLoading                   │
│            AuthAuthenticated             │
│            AuthSigningOut                │
│            AuthUnauthenticated           │
│            AuthFailure                   │
│                                          │
│  AppRouter  (go_router + auth redirect)  │
└────────────────────┬─────────────────────┘
                     │  uses use cases & entities
┌────────────────────▼─────────────────────┐
│                DOMAIN                    │
│                                          │
│  Entities:   AppUser                     │
│              AuthLogEvent                │
│              AuthEventType (enum)        │
│                                          │
│  Repositories (abstract):               │
│    AuthRepository                        │
│    AuthEventRepository                   │
│                                          │
│  Use cases:  GetCurrentUser              │
│              SignInWithGoogle            │
│              SignOut                     │
│              LogAuthEvent                │
└────────────────────┬─────────────────────┘
                     │  implements interfaces
┌────────────────────▼─────────────────────┐
│                  DATA                    │
│                                          │
│  Data sources:                           │
│    AuthRemoteDataSourceImpl              │
│    AuthEventDataSourceImpl               │
│                                          │
│  Repositories:                           │
│    AuthRepositoryImpl                    │
│    AuthEventRepositoryImpl               │
│                                          │
│  Models:     AppUserModel                │
│              AuthEventModel              │
└────────────────────┬─────────────────────┘
                     │
              Firebase SDK
         (firebase_auth · cloud_firestore)
```

---

## Project Structure

```
lib/
├── main.dart               # App entry point
│
├── core/
│   ├── config/
│   │   └── app_config.dart         # AppConfig abstract + ProductionConfig
│   ├── di/
│   │   └── di_container.dart       # get_it setup — wires the full graph
│   ├── error/
│   │   └── failures.dart           # Sealed failure hierarchy
│   ├── router/
│   │   └── app_router.dart         # go_router + auth redirect logic
│   ├── theme/
│   │   ├── app_theme.dart          # AppColors + AppTheme (dark, monochromatic)
│   │   └── app_spacing.dart        # Design tokens — spacing constants
│   └── widgets/
│       └── app_chip.dart           # Shared chip/pill widget
│
└── features/
    └── auth/
        ├── domain/
        │   ├── entities/
        │   │   ├── app_user.dart
        │   │   └── auth_log_event.dart
        │   ├── repositories/
        │   │   ├── auth_repository.dart
        │   │   └── auth_event_repository.dart
        │   └── usecases/
        │       ├── get_current_user.dart
        │       ├── sign_in_with_google.dart
        │       ├── sign_out.dart
        │       └── log_auth_event.dart
        ├── data/
        │   ├── datasources/
        │   │   ├── auth_remote_datasource.dart
        │   │   └── auth_event_datasource.dart
        │   ├── models/
        │   │   ├── app_user_model.dart
        │   │   └── auth_event_model.dart
        │   └── repositories/
        │       ├── auth_repository_impl.dart
        │       └── auth_event_repository_impl.dart
        └── presentation/
            ├── bloc/
            │   ├── auth_bloc.dart
            │   ├── auth_event.dart
            │   └── auth_state.dart
            ├── screens/
            │   ├── login_screen.dart
            │   └── profile_screen.dart
            └── widgets/
                └── google_sign_in_button.dart
```

---

## Auth Feature — State Machine

```
         app launch
              │
     AuthCheckRequested (auto)
              │
    ┌─────────┴──────────┐
    │                    │
AuthAuthenticated   AuthUnauthenticated
    │                    │
 /profile            /login
    │                    │
sign out         sign in tapped
    │                    │
AuthSigningOut      AuthLoading
    │                    │
    │            ┌───────┴──────┐
    │            │              │
    │     AuthAuthenticated  AuthFailure
    │            │              │
    └────────────┘        (snackbar shown)
         │
  AuthUnauthenticated
         │
      /login
```

| State | Meaning |
|---|---|
| `AuthInitial` | Before the startup check runs |
| `AuthUnauthenticated` | No session — show login |
| `AuthLoading` | Sign-in in progress |
| `AuthAuthenticated` | Valid session — show profile |
| `AuthSigningOut` | Sign-out in progress — stay on profile, show spinner |
| `AuthFailure` | Sign-in failed — show snackbar |

---

## Auth Event Logging

Every sign-in, sign-out, and failed attempt is written to the Firestore `auth_events` collection:

```
auth_events/{docId}
  userId    : string
  eventType : "login" | "logout" | "failed_attempt"
  email     : string
  timestamp : Timestamp
```

The standalone admin dashboard at [`../admin`](../admin) reads this collection to display live analytics.

---

## Setup

### Prerequisites

- Flutter SDK ≥ 3.11
- Firebase project with **Authentication** (Google provider) and **Firestore** enabled
- `google-services.json` (Android) / `GoogleService-Info.plist` (iOS) in the correct platform directories

### Install dependencies

```bash
flutter pub get
```

### Run

```bash
flutter run
```
