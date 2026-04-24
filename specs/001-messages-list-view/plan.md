# Implementation Plan: Messages List View

**Branch**: `feature/message-center` | **Date**: 2026-04-24 | **Spec**: [spec.md](spec.md)  
**Input**: Feature specification from `specs/001-messages-list-view/spec.md`

## Summary

Implement a Messages inbox feature for the SpecKitDemo iOS app: a scrollable list of received messages (sender name + subject), with tap-to-open detail view (full message body, timestamp, back navigation) and unread count badge. Built with SwiftUI + MVVM using `@Observable` ViewModels, `NavigationStack` navigation, and an in-memory `MockMessageRepository` behind a protocol interface.

## Technical Context

**Language/Version**: Swift 5.9 (Xcode 15+)  
**Primary Dependencies**: SwiftUI (no external packages)  
**Storage**: In-memory `MockMessageRepository` conforming to `MessageRepository` protocol (no CoreData / network backend required for this feature)  
**Testing**: Swift Testing framework (`@Test`, `#expect`)  
**Target Platform**: iOS 17+  
**Project Type**: iOS mobile app  
**Performance Goals**: Messages list renders within 2 seconds of navigation (SC-001)  
**Constraints**: Standard user isolation — users see only their own messages; no authentication changes required (pre-existing auth assumed)  
**Scale/Scope**: Demo app — small fixed dataset (~20 sample messages); no pagination required for MVP

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- [x] All UI code must use SwiftUI — only SwiftUI views will be created; no UIKit components
- [x] No `.storyboard` or `.xib` files in the project — all UI defined in SwiftUI code
- [x] All code in `.swift` files, no `.m` or `.h` files — Swift-only project
- [x] Tests use `@Test` from Swift Testing, not `class XCTestCase` — Swift Testing used for all ViewModel tests
- [x] Code follows SOLID principles — `MessageRepository` protocol (DIP), single-responsibility ViewModels, open protocol for future implementations
- [x] No unit tests for SwiftUI views — only `MessagesListViewModel` and `MessageDetailViewModel` are tested
- [x] MVVM architecture with ViewModels for business logic — Views are passive observers; all logic in `@Observable` ViewModels
- [x] Use `async/await` and actors, no completion handlers or `DispatchQueue` — ViewModels are `@MainActor`; async functions used throughout
- [x] SwiftLint passes with no warnings — `.swiftlint.yml` added at repo root; run before merge

**Post-design re-check**: All checks remain green. The `MessageRepository` protocol boundary introduces no violations. Mock data strategy is internal and avoids any prohibited patterns.

## Project Structure

### Documentation (this feature)

```text
specs/001-messages-list-view/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output — ViewModel protocol interfaces
│   ├── MessagesListViewModel.md
│   └── MessageDetailViewModel.md
└── tasks.md             # Phase 2 output
```

### Source Code

```text
SpecKitDemo/
├── SpecKitDemoApp.swift                   # App entry — root NavigationStack → MessagesListView
├── Features/
│   └── Messages/
│       ├── Models/
│       │   └── Message.swift              # Message struct + MessageRepository protocol
│       ├── Services/
│       │   └── MockMessageRepository.swift  # In-memory data source
│       ├── ViewModels/
│       │   ├── MessagesListViewModel.swift  # @Observable @MainActor
│       │   └── MessageDetailViewModel.swift # @Observable @MainActor
│       └── Views/
│           ├── MessagesListView.swift       # NavigationStack root, List
│           ├── MessageRowView.swift         # Single row (sender + subject + unread dot)
│           ├── MessageDetailView.swift      # Full message detail
│           └── EmptyMessagesView.swift      # Empty inbox state
├── Resources/
│   └── Messages/
│       └── sample_messages.json            # Seed data for MockMessageRepository
└── Tests/
    └── MessagesTests/
        ├── MessagesListViewModelTests.swift
        └── MessageDetailViewModelTests.swift
```

**Structure Decision**: Option 3-variant (iOS mobile app). Feature code is grouped under `Features/Messages/` with sub-folders per MVVM layer. No separate `api/` layer — data is local-only for this feature. Tests live under `Tests/MessagesTests/`.

## Complexity Tracking

> No constitution violations. Table left blank.

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| — | — | — |
