import SwiftUI

struct ChatScreen: View {

    let messageStore: MessageStore

    var body: some View {

        NavigationStack {

            ScrollView {

                LazyVStack(spacing: 16) {

                    ForEach(messageStore.messages) { message in
                        MessageCard(message: message)
                    }

                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("My Block")
        }
    }
}

#Preview {
    ChatScreen(messageStore: MessageStore())
}
