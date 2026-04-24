import Foundation

struct Message: Identifiable, Equatable, Hashable {
    let id: UUID
    let senderName: String
    let subject: String
    let body: String
    let timestamp: Date
    var isRead: Bool
}

protocol MessageRepository {
    func fetchMessages() async throws -> [Message]
    func markAsRead(id: UUID) async throws
}
