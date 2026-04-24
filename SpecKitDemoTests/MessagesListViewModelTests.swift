import Testing
@testable import SpecKitDemo

@MainActor
struct MessagesListViewModelTests {

    @Test("Initial state has no messages")
    func initialStateHasNoMessages() {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        #expect(viewModel.messages.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
    }

    @Test("loadMessages populates messages")
    func loadMessagesPopulatesMessages() async {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        await viewModel.loadMessages()
        #expect(!viewModel.messages.isEmpty)
        #expect(viewModel.isLoading == false)
    }

    @Test("Messages are sorted newest first")
    func messagesAreSortedNewestFirst() async {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        await viewModel.loadMessages()
        let timestamps = viewModel.messages.map { $0.timestamp }
        #expect(timestamps == timestamps.sorted(by: >))
    }

    @Test("unreadCount reflects unread messages")
    func unreadCountReflectsUnreadMessages() async {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        await viewModel.loadMessages()
        let expected = viewModel.messages.filter { !$0.isRead }.count
        #expect(viewModel.unreadCount == expected)
    }

    @Test("markAsRead decrements unread count")
    func markAsReadDecrementsUnreadCount() async {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        await viewModel.loadMessages()
        guard let unread = viewModel.messages.first(where: { !$0.isRead }) else { return }
        let before = viewModel.unreadCount
        await viewModel.markAsRead(message: unread)
        #expect(viewModel.unreadCount == before - 1)
    }

    @Test("markAsRead updates message isRead flag")
    func markAsReadUpdatesIsReadFlag() async {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        await viewModel.loadMessages()
        guard let unread = viewModel.messages.first(where: { !$0.isRead }) else { return }
        await viewModel.markAsRead(message: unread)
        let updated = viewModel.messages.first(where: { $0.id == unread.id })
        #expect(updated?.isRead == true)
    }

    @Test("markAsRead on already-read message is a no-op")
    func markAsReadOnReadMessageIsNoOp() async {
        let viewModel = MessagesListViewModel(repository: MockMessageRepository())
        await viewModel.loadMessages()
        guard let read = viewModel.messages.first(where: { $0.isRead }) else { return }
        let before = viewModel.unreadCount
        await viewModel.markAsRead(message: read)
        #expect(viewModel.unreadCount == before)
    }
}
