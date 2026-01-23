# PetTracker

A pet daily activity tracking iOS app for overseas pet owners. Emphasis on emotional companionship, simplicity, and reliability.

**MVP scope:** Offline-first, no account system, local notifications, multi-pet support.

## Tech Stack

- **Language:** Swift
- **UI:** SwiftUI
- **Architecture:** MVVM
- **Concurrency:** Swift Concurrency (async/await)
- **Persistence:** SwiftData
- **Minimum iOS:** 17+

## Design
![Design](docs/screenshots/design.png)


## Project Structure

```
PetTracker/
├── App/                        # App entry point and configuration
│   ├── PetTrackerApp.swift
│   └── AppContainer.swift      # Dependency injection container
│
├── Models/                     # SwiftData models
│   ├── Pet.swift
│   └── ActivityRecord.swift
│
├── Services/                   # Data persistence and business logic
│   ├── PetService.swift
│   ├── ActivityService.swift
│   └── NotificationService.swift
│
├── Features/                   # Feature modules (View + ViewModel)
│   ├── Pets/
│   │   ├── PetListView.swift
│   │   ├── PetListViewModel.swift
│   │   ├── PetDetailView.swift
│   │   ├── PetDetailViewModel.swift
│   │   ├── AddPetView.swift
│   │   └── AddPetViewModel.swift
│   │
│   ├── Activities/
│   │   ├── ActivityListView.swift
│   │   ├── ActivityListViewModel.swift
│   │   ├── AddActivityView.swift
│   │   ├── AddActivityViewModel.swift
│   │   └── ActivityTypes.swift
│   │
│   └── Settings/
│       ├── SettingsView.swift
│       ├── SettingsViewModel.swift
│       └── NotificationSettingsView.swift
│
├── Shared/                     # Cross-feature shared code
│   ├── Components/             # Reusable UI components
│   │   ├── PetAvatarView.swift
│   │   ├── ActivityCard.swift
│   │   └── EmptyStateView.swift
│   │
│   ├── Extensions/             # Swift extensions
│   │   ├── Date+Formatting.swift
│   │   └── View+Modifiers.swift
│   │
│   └── Utilities/              # Utilities
│       └── DateHelper.swift
│
└── Resources/                  # Resource files
    ├── Assets.xcassets/
    ├── Localizable.xcstrings
    └── Info.plist
```

## Architecture

```
Views (SwiftUI)
    ↓ owns
ViewModels (ObservableObject)
    ↓ uses
Services (data persistence, domain logic)
    ↓ persists via
SwiftData Models
```

### Key Rules

- Views must not access SwiftData directly
- One ViewModel per View
- Business logic lives in ViewModel or Service layer
- Dependency injection via initializers
- Avoid global state

## Design Decisions

- **Group by feature:** Each feature's View and ViewModel live together for easy maintenance
- **Services are independent:** Services layer is centralized since they're shared across features
- **Flat structure:** Few modules means no need for deep directory nesting

## Domain Model

- A user can have multiple pets
- Each activity record must belong to a pet
- All records are timestamped
- Data must remain accessible offline

## Build

```bash
# Build the project
xcodebuild -scheme PetTracker -destination 'platform=iOS Simulator,name=iPhone 15'

# Run tests
xcodebuild test -scheme PetTracker -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Design Files

UI designs are maintained in `docs/design/pencil.pen` with both Light and Dark theme variants.
