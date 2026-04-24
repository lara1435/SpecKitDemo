import Foundation

final class MockMessageRepository: MessageRepository {
    private var messages: [Message] = MockMessageRepository.seedData()

    func fetchMessages() async throws -> [Message] {
        messages.sorted { $0.timestamp > $1.timestamp }
    }

    func markAsRead(id: UUID) async throws {
        guard let index = messages.firstIndex(where: { $0.id == id }) else { return }
        messages[index].isRead = true
    }

    private static func seedData() -> [Message] {
        let now = Date()
        return [
            Message(
                id: UUID(),
                senderName: "Sarah Johnson",
                subject: "Project Update",
                body: "Hi! Just wanted to let you know that the project is on track for the deadline next Friday. We've completed 80% of the planned features and the remaining items are in progress.\n\nPlease review the attached progress report when you get a chance.",
                timestamp: now.addingTimeInterval(-300),
                isRead: false
            ),
            Message(
                id: UUID(),
                senderName: "Tech Support",
                subject: "Your ticket #4821 has been resolved",
                body: "Your support ticket regarding the login issue has been resolved. The problem was caused by an expired session token. We have updated the system to automatically refresh tokens.\n\nIf you continue to experience issues, please don't hesitate to contact us.",
                timestamp: now.addingTimeInterval(-3600),
                isRead: false
            ),
            Message(
                id: UUID(),
                senderName: "Alex Chen",
                subject: "Meeting tomorrow at 10am",
                body: "Hi, just a quick reminder about our sync meeting tomorrow at 10am. The agenda includes:\n\n1. Q2 results review\n2. Q3 planning\n3. Resource allocation\n\nPlease come prepared with your team's updates.",
                timestamp: now.addingTimeInterval(-7200),
                isRead: true
            ),
            Message(
                id: UUID(),
                senderName: "Newsletter",
                subject: "Weekly Digest — Top stories this week",
                body: "Here are the top stories from this week:\n\n• Industry News: Major trends shaping the market\n• Product Updates: New features released\n• Community Highlights: Stories from our users\n\nClick to read more.",
                timestamp: now.addingTimeInterval(-86400),
                isRead: true
            ),
            Message(
                id: UUID(),
                senderName: "Maria Garcia",
                subject: "Invoice #2026-042 attached",
                body: "Please find attached invoice #2026-042 for services rendered in April. Payment is due within 30 days of receipt.\n\nTotal amount: $2,450.00\n\nThank you for your business!",
                timestamp: now.addingTimeInterval(-172800),
                isRead: false
            ),
            Message(
                id: UUID(),
                senderName: "System Admin",
                subject: "Scheduled maintenance this weekend",
                body: "We will be performing scheduled maintenance this Saturday from 2:00 AM to 6:00 AM UTC. During this time, the service may be unavailable.\n\nWe apologize for any inconvenience.",
                timestamp: now.addingTimeInterval(-259200),
                isRead: true
            ),
            Message(
                id: UUID(),
                senderName: "David Kim",
                subject: "Re: Design review feedback",
                body: "Thanks for the detailed feedback on the mockups! I've addressed all the points you raised:\n\n• Updated the color scheme per brand guidelines\n• Adjusted typography for better readability\n• Simplified the navigation flow\n\nThe updated files are in the shared folder.",
                timestamp: now.addingTimeInterval(-345600),
                isRead: false
            )
        ]
    }
}
