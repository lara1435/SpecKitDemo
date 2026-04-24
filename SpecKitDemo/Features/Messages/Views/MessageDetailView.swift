import SwiftUI

struct MessageDetailView: View {
    @State var viewModel: MessageDetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(viewModel.message.subject.isEmpty ? "(No Subject)" : viewModel.message.subject)
                    .font(.title2)
                    .fontWeight(.bold)
                    .accessibilityAddTraits(.isHeader)

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("From: \(viewModel.message.senderName)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(viewModel.message.timestamp.formatted(date: .long, time: .shortened))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }

                Divider()

                Text(viewModel.message.body)
                    .font(.body)
                    .lineSpacing(4)
            }
            .padding()
        }
        .navigationTitle("Message")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.onAppear()
        }
    }
}
