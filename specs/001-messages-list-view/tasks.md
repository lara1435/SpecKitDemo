# Tasks: Messages List View

**Feature**: Messages List View  
**Branch**: feature/message-center  
**Generated**: April 24, 2026

## Summary

- **Total Tasks**: 18
- **User Stories**: 2 (both P1 priority)
- **Parallel Opportunities**: 4
- **MVP Scope**: User Story 1 (View Messages List)

## Dependencies & Execution Order

```
Phase 1: Setup
    └── T001 → T002

Phase 2: Foundational
    └── T003 → T004 → T005

Phase 3: User Story 1 - View Messages List
    └── T006 → T007 → T008 → T009 → T010 → T011

Phase 4: User Story 2 - View Message Details
    └── T012 → T013 → T014 → T015 → T016

Phase 5: Polish & Cross-Cutting
    └── T017 → T018
```

## Phase 1: Setup

### T001 Create project directory structure

- [x] T001 Create directory structure per implementation plan: Features/Messages/Models, Features/Messages/ViewModels, Features/Messages/Views, Features/Messages/Services, Resources/Messages, Tests/MessagesTests, Utilities/Extensions

### T002 Add sample messages data

- [x] T002 Create sample_messages.json in Resources/Messages/ with test data including sender, subject, body, timestamp, isRead fields

## Phase 2: Foundational

### T003 Implement Message model

- [x] T003 Create Message.swift in Features/Messages/Models/ with Codable, Identifiable, Equatable conformance

### T004 Create MessageDataSource protocol and implementation

- [x] T004 [P] Create MessageDataSource.swift in Features/Messages/Services/ with actor-based async/await data access

### T005 Add localization strings

- [x] T005 [P] Create Localizable.strings in Resources/Messages/ for "Messages", "No Messages", "From", "Subject", "Back"

## Phase 3: User Story 1 - View Messages List

**Goal**: Display a list of messages with sender name and subject, sorted by newest first  
**Independent Test**: Can display messages list with sender/subject, handles empty state, shows unread badge

### T006 Create MessagesListViewModel

- [x] T006 [P] [US1] Create MessagesListViewModel.swift in Features/Messages/ViewModels/ with @Observable, loadMessages(), unreadCount

### T007 Implement MessagesListView UI

- [x] T007 [US1] Create MessagesListView.swift in Features/Messages/Views/ using SwiftUI List with ForEach

### T008 Add unread badge display

- [x] T008 [US1] Add unread count badge to MessagesListView showing number of unread messages

### T009 Implement empty state

- [x] T009 [US1] Add empty state view in MessagesListView when no messages exist

### T010 Add accessibility support

- [x] T010 [US1] Add VoiceOver labels and semantic elements to MessagesListView

### T011 Write unit tests for MessagesListViewModel

- [x] T011 [US1] Create MessagesListViewModelTests.swift in Tests/MessagesTests/ using @Test from Swift Testing

## Phase 4: User Story 2 - View Message Details

**Goal**: Display full message details when user selects a message from the list  
**Independent Test**: Can open message details, displays all fields, supports back navigation

### T012 Create MessageDetailViewModel

- [x] T012 [P] [US2] Create MessageDetailViewModel.swift in Features/Messages/ViewModels/ with @Observable, selectedMessage, markAsRead()

### T013 Implement MessageDetailView UI

- [x] T013 [US2] Create MessageDetailView.swift in Features/Messages/Views/ displaying sender, subject, body, timestamp

### T014 Add back navigation

- [x] T014 [US2] Add navigation back to messages list from MessageDetailView using NavigationStack

### T015 Add read status tracking

- [x] T015 [US2] Implement markAsRead() when viewing message details, update unread count

### T016 Write unit tests for MessageDetailViewModel

- [x] T016 [US2] Create MessageDetailViewModelTests.swift in Tests/MessagesTests/ using @Test from Swift Testing

## Phase 5: Polish & Cross-Cutting

### T017 Run SwiftLint and fix warnings

- [x] T017 [P] Run SwiftLint on all new Swift files and resolve any warnings

### T018 Final integration test

- [x] T018 Build project and run all tests to verify end-to-end functionality

## Parallel Execution Examples

### Example 1: Setup Phase (can run in parallel)
```bash
# Terminal 1: Create directory structure
mkdir -p Features/Messages/{Models,ViewModels,Views,Services}

# Terminal 2: Create sample data
echo '{"messages":[]}' > Resources/Messages/sample_messages.json
```

### Example 2: User Story 1 (can run in parallel after Phase 2)
```bash
# Terminal 1: ViewModel
# Implement MessagesListViewModel.swift

# Terminal 2: Localization
# Create Localizable.strings
```

### Example 3: User Story 2 (can run in parallel after US1)
```bash
# Terminal 1: ViewModel
# Implement MessageDetailViewModel.swift

# Terminal 2: View
# Implement MessageDetailView.swift
```

## Implementation Strategy

**MVP First**: Complete Phase 3 (User Story 1) first - this delivers basic message list functionality.

**Incremental Delivery**:
1. After Phase 3: Users can see messages list with sender/subject
2. After Phase 4: Users can view full message details and navigate back
3. After Phase 5: Full polish with accessibility, localization, and tests

**Key Dependencies**:
- Phase 2 must complete before any User Story phases
- User Story 1 must complete before User Story 2 (list → details flow)
- Tests can be written in parallel with implementation