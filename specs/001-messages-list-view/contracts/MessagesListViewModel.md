# Contract: MessagesListViewModel

**Type**: ViewModel interface (MVVM — View → ViewModel boundary)  
**Consumer**: `MessagesListView`

## Interface

```swift
@Observable
@MainActor
final class MessagesListViewModel {

    // MARK: - Observable State

    /// All messages, sorted by timestamp descending (FR-011)
    var messages: [Message]

    /// True while async load is in progress
    var isLoading: Bool

    /// Non-nil when a load error has occurred
    var errorMessage: String?

    // MARK: - Derived State

    /// Count of messages where isRead == false (FR-010)
    var unreadCount: Int { messages.filter { !$0.isRead }.count }

    // MARK: - Initialisation

    init(repository: MessageRepository)

    // MARK: - Intent

    /// Fetches messages from the repository and populates `messages`
    func loadMessages() async

    /// Marks a message as read and refreshes the list
    func markAsRead(message: Message) async
}
```

## Behaviour Contract

| Scenario | Pre-condition | Post-condition |
|----------|--------------|----------------|
| `loadMessages()` success | `isLoading == false` | `messages` populated, sorted newest-first; `isLoading == false` |
| `loadMessages()` failure | Any | `errorMessage` set; `messages` unchanged |
| `markAsRead(message:)` | `message.isRead == false` | Matching message in `messages` has `isRead == true`; `unreadCount` decremented |
| Empty inbox | Repository returns `[]` | `messages.isEmpty == true`; empty state shown in View |

## Responsibilities

- **In scope**: Fetch, sort, and expose messages; track read/unread state
- **Out of scope**: Navigation (driven by View via `NavigationLink`); authentication
