# Data Model: Messages List View

**Feature**: Messages List View  
**Date**: April 24, 2026

## Entities

### Message

Represents a message sent to the user.

| Field | Type | Description | Validation |
|-------|------|-------------|------------|
| id | UUID | Unique identifier | Required, auto-generated |
| senderName | String | Name of the sender | Required, non-empty |
| subject | String | Message subject line | Required, non-empty |
| body | String | Message content | Required |
| timestamp | Date | When message was received | Required |
| isRead | Bool | Read/unread status | Default: false |

### MessageList

A collection of messages with computed properties.

| Field | Type | Description |
|-------|------|-------------|
| messages | [Message] | Array of Message objects |
| unreadCount | Int | Computed count of unread messages |

## Relationships

- MessageList contains zero or more Message entities
- Messages are sorted by timestamp (newest first)

## State Transitions

- **New Message**: isRead = false
- **Read Message**: isRead = true (when user opens details)
- **Unread**: isRead = false (can be toggled)

## Validation Rules

1. All Message fields are required
2. senderName must be non-empty string
3. subject must be non-empty string
4. timestamp must be valid Date
5. id must be valid UUID

## Sample Data Structure

```json
{
  "messages": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "senderName": "John Doe",
      "subject": "Welcome to the app",
      "body": "Thank you for joining us...",
      "timestamp": "2026-04-24T10:30:00Z",
      "isRead": false
    }
  ]
}
```