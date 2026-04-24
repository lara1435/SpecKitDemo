import Foundation

@Observable
final class MessagesListViewModel {
    var messages: [Message] = []
    var isLoading = false
    var errorMessage: String?

    var unreadCount: Int {
        messages.filter { !$0.isRead }.count
    }

    private let repository: MessageRepository

    init(repository: MessageRepository = MockMessageRepository()) {
        self.repository = repository
    }

    func loadMessages() async {
        isLoading = true
        errorMessage = nil
        do {
            messages = try await repository.fetchMessages()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func markAsRead(message: Message) async {
        guard !message.isRead else { return }
        do {
            try await repository.markAsRead(id: message.id)
            if let index = messages.firstIndex(where: { $0.id == message.id }) {
                messages[index].isRead = true
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
