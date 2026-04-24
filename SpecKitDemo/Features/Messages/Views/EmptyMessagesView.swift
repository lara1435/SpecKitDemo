import SwiftUI

struct EmptyMessagesView: View {
    var body: some View {
        ContentUnavailableView(
            "No Messages",
            systemImage: "tray",
            description: Text("You have no messages. New messages will appear here.")
        )
    }
}

#Preview {
    EmptyMessagesView()
}
