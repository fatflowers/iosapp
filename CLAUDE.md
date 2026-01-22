# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

iOS app for pet daily activity tracking. Target: overseas pet owners. Emphasis on emotional companionship, simplicity, reliability.

**MVP scope:** Offline-first, no account system, local notifications, multi-pet support.

## Tech Stack

- **Language:** Swift
- **UI:** SwiftUI (no UIKit unless explicitly requested)
- **Architecture:** MVVM
- **Concurrency:** Swift Concurrency (async/await)
- **Persistence:** SwiftData
- **Minimum iOS:** 17+

## Build Commands

```bash
# Build the project
xcodebuild -scheme PetTracker -destination 'platform=iOS Simulator,name=iPhone 15'

# Run tests
xcodebuild test -scheme PetTracker -destination 'platform=iOS Simulator,name=iPhone 15'

# Run a single test
xcodebuild test -scheme PetTracker -destination 'platform=iOS Simulator,name=iPhone 15' -only-testing:PetTrackerTests/TestClassName/testMethodName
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

**Key rules:**
- Views must not access SwiftData directly
- One ViewModel per View
- Business logic lives in ViewModel or Service layer
- Dependency injection via initializers
- Avoid global state

## Domain Model

- A user can have multiple pets
- Each activity record must belong to a pet
- All records are timestamped
- Data must remain accessible offline

## Code Style

- Clear naming over brevity
- Prefer value types where possible
- Avoid overly large ViewModels
- Avoid unnecessary protocols
- Prefer simple solutions over complex abstractions
