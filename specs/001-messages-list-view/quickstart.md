# Quickstart: Messages List View Feature

**Feature**: Messages List View  
**Date**: April 24, 2026

## Prerequisites

- Xcode 15+ 
- iOS 17+ deployment target
- Swift 5.9+

## Project Setup

### 1. Add Message Feature Files

Create the following directory structure under `SpecKitDemo/`:

```
Features/Messages/
├── Models/
├── ViewModels/
├── Views/
└── Services/
```

### 2. Add Sample Data

Create `Resources/Messages/sample_messages.json` with test data.

### 3. Add Tests

Create `Tests/MessagesTests/` directory for unit tests.

## Implementation Order

1. **Message Model** (`Message.swift`) - Core data structure
2. **MessageDataSource** (`MessageDataSource.swift`) - Data access layer
3. **MessagesListViewModel** - Business logic for list
4. **MessageDetailViewModel** - Business logic for details
5. **MessagesListView** - UI for message list
6. **MessageDetailView** - UI for message details
7. **Unit Tests** - Test models and data source

## Running the App

1. Open `SpecKitDemo.xcodeproj` in Xcode
2. Select a simulator (iPhone 15 Pro recommended)
3. Press Cmd+R to build and run

## Running Tests

1. In Xcode, press Cmd+U to run all tests
2. Or use: `xcodebuild test -scheme SpecKitDemo`

## Verification

- [ ] Messages list displays with sender name and subject
- [ ] Selecting a message opens details page
- [ ] Back navigation works
- [ ] Unread badge shows correct count
- [ ] Empty state displays when no messages
- [ ] Accessibility VoiceOver works
- [ ] Localization strings display correctly
- [ ] Unit tests pass