import SwiftUI

struct MainTabView: View {
    @State private var messageStore = MessageStore()

    var body: some View {
        TabView {
            MapScreen()
                .tabItem {
                    Image(systemName: "map")
                    Text("Map")
                }

            ChatScreen(messageStore: messageStore)
                .tabItem {
                    Image(systemName: "message.fill")
                    Text("Chat")
                }

            PostScreen(messageStore: messageStore)
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                    Text("Post")
                }

            ProfileScreen()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
    }
}
