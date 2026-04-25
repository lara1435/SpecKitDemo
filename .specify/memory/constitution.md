<!--
Sync Impact Report
Version change: 1.2.0 → 1.3.0
List of modified principles: None (new principle added)
Added sections: SwiftLint principle
Removed sections: None
Templates requiring updates: ✅ plan-template.md (added SwiftLint check to Constitution Check)
Follow-up TODOs: None
-->
# SpecKitDemo Constitution

## Core Principles

### I. SwiftUI and Swift Only
All development must use SwiftUI for user interfaces and Swift for all code. No other UI frameworks (UIKit, AppKit) or programming languages are allowed.

### II. No Storyboards or XIBs
Interface Builder files (storyboards and XIBs) are prohibited. All UI must be defined programmatically in SwiftUI code.

### III. No Objective-C
Objective-C is not permitted. All code must be written in Swift.

### IV. Swift Testing Framework
Use the Swift Testing framework for writing unit tests. XCTest is not allowed.

### V. SOLID Principles
Adhere to SOLID principles in all code design: Single Responsibility, Open-Closed, Liskov Substitution, Interface Segregation, Dependency Inversion.

### VI. No Unit Tests for SwiftUI
Do not write unit tests for SwiftUI views or UI components. Testing should focus on business logic, models, and view models.

### VII. MVVM Architecture
Use Model-View-ViewModel (MVVM) architecture for all SwiftUI applications. Views observe ViewModels via @Observable or @StateObject. Business logic resides in ViewModels, not Views.

### VIII. Structured Concurrency
Use Swift's async/await, structured concurrency, and actors for all asynchronous operations. Never use completion handlers, DispatchQueue, or OperationQueue. Use actors for thread-safe state management.

### IX. SwiftLint
Run SwiftLint on all code before committing. Configure SwiftLint with a .swiftlint.yml file in the project root. All lint warnings must be resolved before merge.

## Technology Stack
iOS/macOS development using SwiftUI, Swift 5+, Xcode 15+.

## Development Workflow
Code reviews required for all changes. Automated testing must pass. Follow TDD for business logic, but excluding SwiftUI views.

## Governance
Constitution supersedes all other practices. Amendments require documentation and approval.

**Version**: 1.3.0 | **Ratified**: 2026-04-22 | **Last Amended**: 2026-04-23
