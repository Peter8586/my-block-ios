import SwiftUI

struct PostScreen: View {
    let messageStore: MessageStore

    @State private var messageText = ""
    @State private var selectedCategory = "General"

    let categories = ["General", "Safety", "Lost & Found", "Update", "Urgent"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Category") {
                    Picker("Choose Category", selection: $selectedCategory) {
                        ForEach(categories, id: \.self) { category in
                            Text(category)
                        }
                    }
                }

                Section("Message") {
                    TextEditor(text: $messageText)
                        .frame(height: 150)
                }

                Section {
                    Button("Post to My Block") {
                        messageStore.addMessage(
                            text: messageText,
                            category: selectedCategory
                        )

                        messageText = ""
                        selectedCategory = "General"
                    }
                    .disabled(messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .navigationTitle("New Post")
        }
    }
}

#Preview {
    PostScreen(messageStore: MessageStore())
}
