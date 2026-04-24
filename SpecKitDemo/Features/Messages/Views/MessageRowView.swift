import SwiftUI

struct MessageRowView: View {
    let message: Message

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(message.isRead ? Color.clear : Color.blue)
                .frame(width: 10, height: 10)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(message.senderName)
                        .font(.headline)
                        .fontWeight(message.isRead ? .regular : .semibold)

                    Spacer()

                    Text(message.timestamp, style: .relative)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Text(message.subject.isEmpty ? "(No Subject)" : message.subject)
                    .font(.subheadline)
                    .foregroundStyle(message.isRead ? .secondary : .primary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(
            "\(message.isRead ? "" : "Unread. ")From \(message.senderName). \(message.subject.isEmpty ? "No subject" : message.subject)"
        )
        .accessibilityHint("Double tap to open message")
    }
}

#Preview {
    MessageRowView(message: Message(
        id: UUID(),
        senderName: "Sarah Johnson",
        subject: "Project Update",
        body: "Preview body",
        timestamp: Date(),
        isRead: false
    ))
    .padding()
}
