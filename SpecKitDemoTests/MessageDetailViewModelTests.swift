import Testing
@testable import SpecKitDemo

@MainActor
struct MessageDetailViewModelTests {

    private func makeMessage(isRead: Bool = false) -> Message {
        Message(
            id: UUID(),
            senderName: "Test Sender",
            subject: "Test Subject",
            body: "Test body content",
            timestamp: Date(),
            isRead: isRead
        )
    }

    @Test("onAppear marks unread message as read in list")
    func onAppearMarksUnreadMessageAsReadInList() async {
        let listViewModel = MessagesListViewModel(repository: MockMessageRepository())
        await listViewModel.loadMessages()
        guard let unread = listViewModel.messages.first(where: { !$0.isRead }) else { return }
        let detailViewModel = MessageDetailViewModel(message: unread, listViewModel: listViewModel)
        await detailViewModel.onAppear()
        let updated = listViewModel.messages.first(where: { $0.id == unread.id })
        #expect(updated?.isRead == true)
    }

    @Test("onAppear does not change unread count for already-read message")
    func onAppearDoesNotChangeCountForReadMessage() async {
        let listViewModel = MessagesListViewModel(repository: MockMessageRepository())
        await listViewModel.loadMessages()
        guard let read = listViewModel.messages.first(where: { $0.isRead }) else { return }
        let before = listViewModel.unreadCount
        let detailViewModel = MessageDetailViewModel(message: read, listViewModel: listViewModel)
        await detailViewModel.onAppear()
        #expect(listViewModel.unreadCount == before)
    }

    @Test("Message fields are accessible via viewModel")
    func messageFieldsAccessible() {
        let listViewModel = MessagesListViewModel(repository: MockMessageRepository())
        let message = makeMessage()
        let detailViewModel = MessageDetailViewModel(message: message, listViewModel: listViewModel)
        #expect(detailViewModel.message.senderName == "Test Sender")
        #expect(detailViewModel.message.subject == "Test Subject")
        #expect(detailViewModel.message.body == "Test body content")
    }

    @Test("onAppear updates local message state")
    func onAppearUpdatesLocalMessageState() async {
        let listViewModel = MessagesListViewModel(repository: MockMessageRepository())
        await listViewModel.loadMessages()
        guard let unread = listViewModel.messages.first(where: { !$0.isRead }) else { return }
        let detailViewModel = MessageDetailViewModel(message: unread, listViewModel: listViewModel)
        #expect(detailViewModel.message.isRead == false)
        await detailViewModel.onAppear()
        #expect(detailViewModel.message.isRead == true)
    }
}
