//
//  MessageCard.swift
//  myBlock
//
//  Created by Peter Pineda on 5/11/26.
//

import Foundation
import SwiftUI

struct MessageCard: View {
    let message: BlockMessage

    var body: some View {
        var categoryColor: Color {
            switch message.category {
            case "Safety":
                return .red

            case "Urgent":
                return .orange

            case "Lost & Found":
                return .green

            case "Update":
                return .blue

            default:
                return .gray
            }
        }
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Circle()
                    .fill(.blue.opacity(0.2))
                    .frame(width: 40, height: 40)
                    .overlay {
                        Text(String(message.userName.prefix(1)))
                            .font(.headline)
                            .foregroundStyle(.blue)
                    }

                VStack(alignment: .leading) {
                    Text(message.userName)
                        .font(.headline)

                    Text(message.time)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text(message.category)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(categoryColor.opacity(0.15))
                    .foregroundStyle(categoryColor)
                    .clipShape(Capsule())
            }

            Text(message.message)
                .font(.body)
                .foregroundStyle(.primary)
        }
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 2)
    }
}

#Preview {
    MessageCard(message: mockMessages[0])
}
