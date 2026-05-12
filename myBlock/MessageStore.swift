import Foundation
import SwiftUI

@Observable
class MessageStore {
    var messages: [BlockMessage] = mockMessages

    func addMessage(text: String, category: String) {
        let newMessage = BlockMessage(
            userName: "Peter",
            message: text,
            time: "Now",
            category: category
        )

        messages.insert(newMessage, at: 0)
    }
}
