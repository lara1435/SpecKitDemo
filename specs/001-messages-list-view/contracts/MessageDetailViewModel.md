# Contract: MessageDetailViewModel

**Type**: ViewModel interface (MVVM — View → ViewModel boundary)  
**Consumer**: `MessageDetailView`

## Interface

```swift
@Observable
@MainActor
final class MessageDetailViewModel {

    // MARK: - Observable State

    /// The message being displayed
    let message: Message

    // MARK: - Initialisation

    init(message: Message, repository: MessageRepository)

    // MARK: - Intent

    /// Called when detail view appears; marks the message as read in the repository
    func onAppear() async
}
```

## Behaviour Contract

| Scenario | Pre-condition | Post-condition |
|----------|--------------|----------------|
| `onAppear()` — message unread | `message.isRead == false` | `repository.markAsRead(id:)` called; parent list `unreadCount` decremented (via shared repository) |
| `onAppear()` — message already read | `message.isRead == true` | No-op; no repository call made |
| View dismissed | Any | Navigation pop handled by SwiftUI `NavigationStack`; no ViewModel action required |

## Displayed Fields

| Spec Requirement | Field | Formatting |
|-----------------|-------|------------|
| FR-006: sender | `message.senderName` | Plain string |
| FR-006: subject | `message.subject` | Plain string; `"(No Subject)"` when empty |
| FR-006: body | `message.body` | Plain multiline text |
| FR-006: timestamp | `message.timestamp` | Formatted as `"MMM d, yyyy h:mm a"` |

## Responsibilities

- **In scope**: Expose message fields for display; trigger read-marking on appear
- **Out of scope**: Navigation back to list (handled by SwiftUI `NavigationStack`); editing messages
