import SwiftUI

struct MessagesListView: View {
    @State private var viewModel = MessagesListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                        .accessibilityLabel("Loading messages")
                } else if viewModel.messages.isEmpty {
                    EmptyMessagesView()
                } else {
                    List(viewModel.messages) { message in
                        NavigationLink(value: message) {
                            MessageRowView(message: message)
                        }
                        .listRowSeparator(.visible)
                    }
                    .listStyle(.plain)
                    .accessibilityLabel("Messages list")
                }
            }
            .navigationTitle("Messages")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                if viewModel.unreadCount > 0 {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Text("\(viewModel.unreadCount)")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(.red, in: Capsule())
                            .accessibilityLabel("\(viewModel.unreadCount) unread \(viewModel.unreadCount == 1 ? "message" : "messages")")
                    }
                }
            }
            .navigationDestination(for: Message.self) { message in
                MessageDetailView(
                    viewModel: MessageDetailViewModel(message: message, listViewModel: viewModel)
                )
            }
            .task {
                await viewModel.loadMessages()
            }
            .alert(
                "Error",
                isPresented: Binding(
                    get: { viewModel.errorMessage != nil },
                    set: { if !$0 { viewModel.errorMessage = nil } }
                )
            ) {
                Button("OK") { viewModel.errorMessage = nil }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
}

#Preview {
    MessagesListView()
}
