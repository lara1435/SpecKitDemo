import Foundation

@Observable
final class MessageDetailViewModel {
    private(set) var message: Message
    private let listViewModel: MessagesListViewModel

    init(message: Message, listViewModel: MessagesListViewModel) {
        self.message = message
        self.listViewModel = listViewModel
    }

    func onAppear() async {
        await listViewModel.markAsRead(message: message)
        if let updated = listViewModel.messages.first(where: { $0.id == message.id }) {
            message = updated
        }
    }
}
